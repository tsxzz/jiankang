package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;
import com.ruoyi.common.exception.ServiceException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.ruoyi.system.domain.HealthAssessmentMethod;
import com.ruoyi.system.domain.HealthAssessmentRecord;
import com.ruoyi.system.domain.HealthData;
import com.ruoyi.system.domain.dto.AssessmentItemResult;
import com.ruoyi.system.mapper.HealthAssessmentRecordMapper;
import com.ruoyi.system.service.IHealthAssessmentEvaluateService;
import com.ruoyi.system.service.IHealthAssessmentMethodService;
import com.ruoyi.system.service.IHealthDataService;

@Service
public class HealthAssessmentEvaluateServiceImpl implements IHealthAssessmentEvaluateService
{
    private static final String TYPE_BP = "BLOOD_PRESSURE";
    private static final String TYPE_BMI = "BMI";
    private static final String TYPE_TREND = "WEIGHT_TREND";

    private final ObjectMapper objectMapper = new ObjectMapper();

    @Autowired
    private IHealthAssessmentMethodService assessmentMethodService;

    @Autowired
    private IHealthDataService healthDataService;

    @Autowired
    private HealthAssessmentRecordMapper healthAssessmentRecordMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Map<String, Object> runForProfile(Long profileId)
    {
        if (profileId == null || !healthDataService.profileExists(profileId))
        {
            throw new ServiceException("档案不存在");
        }
        Map<String, Object> out = new HashMap<>();
        List<HealthAssessmentMethod> methods = assessmentMethodService.selectEnabledForMini();
        List<HealthData> dataRows = healthDataService.selectMiniList(profileId, 120);
        List<AssessmentItemResult> items = new ArrayList<>();
        String overall = "ok";
        for (HealthAssessmentMethod method : methods)
        {
            AssessmentItemResult item = evaluateOne(method, dataRows);
            items.add(item);
            overall = worse(overall, item.getResultLevel());
            persist(profileId, method, item);
        }
        out.put("items", items);
        out.put("overallLevel", overall);
        out.put("overallSummary", summaryForOverall(overall));
        return out;
    }

    private void persist(Long profileId, HealthAssessmentMethod method, AssessmentItemResult item)
    {
        ObjectNode snap = objectMapper.createObjectNode();
        snap.put("methodCode", method.getMethodCode());
        snap.put("assessmentType", method.getAssessmentType());
        String raw = snap.toString();
        HealthAssessmentRecord rec = new HealthAssessmentRecord();
        rec.setProfileId(profileId);
        rec.setMethodId(method.getMethodId());
        rec.setMethodName(method.getMethodName());
        rec.setSummary(item.getSummary());
        rec.setDetail(item.getDetail());
        rec.setResultLevel(item.getResultLevel());
        rec.setRawInputJson(raw.length() > 1900 ? raw.substring(0, 1900) : raw);
        rec.setCreateTime(new Date());
        healthAssessmentRecordMapper.insert(rec);
        item.setRecordId(rec.getRecordId());
    }

    private AssessmentItemResult evaluateOne(HealthAssessmentMethod method, List<HealthData> dataRows)
    {
        AssessmentItemResult r = new AssessmentItemResult();
        r.setMethodId(method.getMethodId());
        r.setMethodName(method.getMethodName());
        r.setMethodCode(method.getMethodCode());
        r.setAssessmentType(method.getAssessmentType());
        JsonNode cfg = parseConfig(method.getConfigJson());
        if (cfg == null)
        {
            r.setResultLevel("warn");
            r.setSummary("规则配置异常");
            r.setDetail("方法「" + method.getMethodName() + "」的 config_json 无法解析，请在后台检查 JSON 格式。");
            return r;
        }
        String type = method.getAssessmentType();
        if (TYPE_BP.equalsIgnoreCase(type))
        {
            return evalBloodPressure(method, dataRows, cfg, r);
        }
        if (TYPE_BMI.equalsIgnoreCase(type))
        {
            return evalBmi(method, dataRows, cfg, r);
        }
        if (TYPE_TREND.equalsIgnoreCase(type))
        {
            return evalWeightTrend(method, dataRows, cfg, r);
        }
        r.setResultLevel("warn");
        r.setSummary("未知评估类型");
        r.setDetail("暂不支持的 assessment_type：" + type);
        return r;
    }

    private JsonNode parseConfig(String json)
    {
        if (!StringUtils.hasText(json))
        {
            return objectMapper.createObjectNode();
        }
        try
        {
            return objectMapper.readTree(json);
        }
        catch (Exception e)
        {
            return null;
        }
    }

    private AssessmentItemResult evalBloodPressure(HealthAssessmentMethod method, List<HealthData> rows, JsonNode cfg, AssessmentItemResult r)
    {
        int idealSys = cfg.path("idealSys").asInt(120);
        int idealDia = cfg.path("idealDia").asInt(80);
        int normalSysHi = cfg.path("normalSysHigh").asInt(129);
        int normalDiaHi = cfg.path("normalDiaHigh").asInt(84);
        HealthData latest = rows.stream()
            .filter(d -> d.getBpHigh() != null && d.getBpLow() != null && d.getBpHigh() > 0 && d.getBpLow() > 0)
            .max(Comparator.comparing(HealthData::getRecordDate, Comparator.nullsFirst(Comparator.naturalOrder()))
                .thenComparing(HealthData::getDataId, Comparator.nullsFirst(Comparator.naturalOrder())))
            .orElse(null);
        if (latest == null)
        {
            r.setResultLevel("warn");
            r.setSummary("暂无血压数据");
            r.setDetail("请在「健康数据」中至少录入一条带收缩压/舒张压的记录，再执行本评估。");
            return r;
        }
        int sys = latest.getBpHigh();
        int dia = latest.getBpLow();
        String date = latest.getRecordDate() != null ? latest.getRecordDate().toString() : "";
        if (sys < idealSys && dia < idealDia)
        {
            r.setResultLevel("ok");
            r.setSummary("血压理想");
            r.setDetail(String.format("依据 %s 的记录 %d/%d mmHg，处于理想水平（＜%d/%d）。建议保持运动与低盐饮食。", date, sys, dia, idealSys, idealDia));
            return r;
        }
        if (sys <= normalSysHi && dia <= normalDiaHi)
        {
            r.setResultLevel("ok");
            r.setSummary("血压正常高值或可接受");
            r.setDetail(String.format("依据 %s 的记录 %d/%d mmHg，处于正常偏高但未达高血压诊断阈值（≤%d/%d）。注意作息与监测。", date, sys, dia, normalSysHi, normalDiaHi));
            return r;
        }
        if (sys < 140 && dia < 90)
        {
            r.setResultLevel("warn");
            r.setSummary("血压升高（1 级趋势）");
            r.setDetail(String.format("记录为 %d/%d mmHg，已高于正常高值，建议复测并保持随访；若持续偏高请咨询医生。", sys, dia));
            return r;
        }
        r.setResultLevel("risk");
        r.setSummary("血压明显升高");
        r.setDetail(String.format("记录为 %d/%d mmHg，已达到较高水平，建议尽快就医评估并遵医嘱用药与生活方式干预。本结果仅供健康管理参考。", sys, dia));
        return r;
    }

    private AssessmentItemResult evalBmi(HealthAssessmentMethod method, List<HealthData> rows, JsonNode cfg, AssessmentItemResult r)
    {
        double low = cfg.path("low").asDouble(18.5);
        double normalMax = cfg.path("normalMax").asDouble(24.0);
        double overMax = cfg.path("overMax").asDouble(28.0);
        double heightCm = cfg.path("defaultHeightCm").asDouble(170.0);
        HealthData latest = rows.stream()
            .filter(d -> d.getWeight() != null && d.getWeight().doubleValue() > 0)
            .max(Comparator.comparing(HealthData::getRecordDate, Comparator.nullsFirst(Comparator.naturalOrder()))
                .thenComparing(HealthData::getDataId, Comparator.nullsFirst(Comparator.naturalOrder())))
            .orElse(null);
        if (latest == null)
        {
            r.setResultLevel("warn");
            r.setSummary("暂无体重数据");
            r.setDetail("请在「健康数据」中录入体重。BMI 使用规则中的参考身高 " + (int) heightCm + " cm，可在后台「评估方法」中修改 defaultHeightCm。");
            return r;
        }
        double w = latest.getWeight().doubleValue();
        double hM = heightCm / 100.0;
        double bmi = w / (hM * hM);
        BigDecimal bmiBd = BigDecimal.valueOf(bmi).setScale(1, RoundingMode.HALF_UP);
        String date = latest.getRecordDate() != null ? latest.getRecordDate().toString() : "";
        if (bmi < low)
        {
            r.setResultLevel("warn");
            r.setSummary("体重偏低");
            r.setDetail(String.format("按身高约 %.0f cm、体重 %.1f kg，BMI≈%s（参考下限 %.1f）。建议关注营养摄入，必要时咨询医生。", heightCm, w, bmiBd, low));
            return r;
        }
        if (bmi <= normalMax)
        {
            r.setResultLevel("ok");
            r.setSummary("BMI 正常");
            r.setDetail(String.format("按 %s 体重 %.1f kg、参考身高 %.0f cm，BMI≈%s，处于 %.1f～%.1f 的常见正常区间。", date, w, heightCm, bmiBd, low, normalMax));
            return r;
        }
        if (bmi <= overMax)
        {
            r.setResultLevel("warn");
            r.setSummary("超重");
            r.setDetail(String.format("BMI≈%s，介于超重范围（%.1f～%.1f）。建议控制饮食热量、增加有氧与力量训练。", bmiBd, normalMax, overMax));
            return r;
        }
        r.setResultLevel("risk");
        r.setSummary("肥胖风险较高");
        r.setDetail(String.format("BMI≈%s，已超过 %.1f。建议在医生指导下制定减重计划，并复查血压、血脂、血糖等指标。", bmiBd, overMax));
        return r;
    }

    private AssessmentItemResult evalWeightTrend(HealthAssessmentMethod method, List<HealthData> rows, JsonNode cfg, AssessmentItemResult r)
    {
        int minRecords = cfg.path("minRecords").asInt(2);
        double warnLoss = cfg.path("warnLossKg").asDouble(3.0);
        double warnGain = cfg.path("warnGainKg").asDouble(4.0);
        int days = cfg.path("days").asInt(90);
        List<HealthData> inWindow = rows.stream()
            .filter(d -> d.getRecordDate() != null && d.getWeight() != null && d.getWeight().doubleValue() > 0)
            .filter(d -> !d.getRecordDate().toInstant().atZone(java.time.ZoneId.systemDefault()).toLocalDate()
                .isBefore(java.time.LocalDate.now().minusDays(days)))
            .sorted(Comparator.comparing(HealthData::getRecordDate))
            .collect(Collectors.toList());
        if (inWindow.size() < minRecords)
        {
            r.setResultLevel("warn");
            r.setSummary("体重数据不足");
            r.setDetail(String.format("近 %d 天内有效体重记录少于 %d 条，暂无法判断趋势。请多录入几次健康数据。", days, minRecords));
            return r;
        }
        HealthData oldest = inWindow.get(0);
        HealthData newest = inWindow.get(inWindow.size() - 1);
        double delta = newest.getWeight().subtract(oldest.getWeight()).doubleValue();
        String d0 = oldest.getRecordDate().toString();
        String d1 = newest.getRecordDate().toString();
        if (delta <= -warnLoss)
        {
            r.setResultLevel("warn");
            r.setSummary("体重下降偏快");
            r.setDetail(String.format("自 %s（%.1f kg）至 %s（%.1f kg）下降约 %.1f kg，超出常见关注阈值 %.1f kg。如非刻意减重，建议就医排查。", d0, oldest.getWeight().doubleValue(), d1, newest.getWeight().doubleValue(), -delta, warnLoss));
            return r;
        }
        if (delta >= warnGain)
        {
            r.setResultLevel("warn");
            r.setSummary("体重上升偏快");
            r.setDetail(String.format("自 %s（%.1f kg）至 %s（%.1f kg）上升约 %.1f kg，超出阈值 %.1f kg。建议关注饮食与运动。", d0, oldest.getWeight().doubleValue(), d1, newest.getWeight().doubleValue(), delta, warnGain));
            return r;
        }
        r.setResultLevel("ok");
        r.setSummary("体重波动平稳");
        r.setDetail(String.format("在观察期内从 %.1f kg 到 %.1f kg，变化约 %+.1f kg，未超过预警阈值。", oldest.getWeight().doubleValue(), newest.getWeight().doubleValue(), delta));
        return r;
    }

    private static String worse(String a, String b)
    {
        int ra = rank(a);
        int rb = rank(b);
        return rb > ra ? b : a;
    }

    private static int rank(String level)
    {
        if ("risk".equalsIgnoreCase(level))
        {
            return 2;
        }
        if ("warn".equalsIgnoreCase(level))
        {
            return 1;
        }
        return 0;
    }

    private static String summaryForOverall(String overall)
    {
        if ("risk".equalsIgnoreCase(overall))
        {
            return "综合：存在需重点关注项，建议尽快咨询医生。";
        }
        if ("warn".equalsIgnoreCase(overall))
        {
            return "综合：部分指标需关注，请结合建议调整生活方式或补充数据。";
        }
        return "综合：当前评估项整体尚可，请继续保持规律监测。";
    }
}
