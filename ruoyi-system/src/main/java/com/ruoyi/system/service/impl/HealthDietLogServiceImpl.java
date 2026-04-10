package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.ruoyi.common.utils.DateUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthDietGoal;
import com.ruoyi.system.domain.HealthDietLog;
import com.ruoyi.system.domain.HealthFood;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthDietLogMapper;
import com.ruoyi.system.mapper.HealthFoodMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthDietGoalService;
import com.ruoyi.system.service.IHealthDietLogService;
import com.ruoyi.system.service.IHealthFoodService;

@Service
public class HealthDietLogServiceImpl extends ServiceImpl<HealthDietLogMapper, HealthDietLog> implements IHealthDietLogService
{
    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Autowired
    private HealthFoodMapper healthFoodMapper;

    @Autowired
    private IHealthFoodService healthFoodService;

    @Autowired
    private IHealthDietGoalService healthDietGoalService;

    @Override
    public List<HealthDietLog> selectAdminList(HealthDietLog query)
    {
        List<Long> profileScope = null;
        if (StringUtils.hasText(query.getProfileNickName()) || StringUtils.hasText(query.getProfilePhonenumber()))
        {
            LambdaQueryWrapper<HealthUserProfile> pw = new LambdaQueryWrapper<>();
            pw.like(StringUtils.hasText(query.getProfileNickName()), HealthUserProfile::getNickName, query.getProfileNickName());
            pw.like(StringUtils.hasText(query.getProfilePhonenumber()), HealthUserProfile::getPhonenumber, query.getProfilePhonenumber());
            List<HealthUserProfile> plist = healthUserProfileMapper.selectList(pw);
            profileScope = plist.stream().map(HealthUserProfile::getProfileId).filter(Objects::nonNull).distinct().collect(Collectors.toList());
            if (profileScope.isEmpty())
            {
                return Collections.emptyList();
            }
        }
        LambdaQueryWrapper<HealthDietLog> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            if (query.getProfileId() != null && !profileScope.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            w.in(HealthDietLog::getProfileId, profileScope);
        }
        w.eq(query.getProfileId() != null, HealthDietLog::getProfileId, query.getProfileId())
            .eq(query.getFoodId() != null, HealthDietLog::getFoodId, query.getFoodId())
            .eq(StringUtils.hasText(query.getMealType()), HealthDietLog::getMealType, query.getMealType())
            .ge(StringUtils.hasText(query.getBeginLogDate()), HealthDietLog::getLogDate, query.getBeginLogDate())
            .le(StringUtils.hasText(query.getEndLogDate()), HealthDietLog::getLogDate, query.getEndLogDate())
            .orderByDesc(HealthDietLog::getLogDate)
            .orderByDesc(HealthDietLog::getCreateTime)
            .orderByDesc(HealthDietLog::getLogId);
        List<HealthDietLog> rows = this.list(w);
        attachRefs(rows);
        return rows;
    }

    private void attachRefs(List<HealthDietLog> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthDietLog::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> fids = rows.stream().map(HealthDietLog::getFoodId).filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, HealthUserProfile> pmap = Collections.emptyMap();
        if (!pids.isEmpty())
        {
            List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
                new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
            pmap = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        }
        Map<Long, HealthFood> fmap = Collections.emptyMap();
        if (!fids.isEmpty())
        {
            List<HealthFood> flist = healthFoodMapper.selectList(
                new LambdaQueryWrapper<HealthFood>().in(HealthFood::getFoodId, fids));
            fmap = flist.stream().collect(Collectors.toMap(HealthFood::getFoodId, Function.identity(), (a, b) -> a));
        }
        for (HealthDietLog r : rows)
        {
            HealthUserProfile p = pmap.get(r.getProfileId());
            if (p != null)
            {
                r.setProfileNickName(p.getNickName());
                r.setProfilePhonenumber(p.getPhonenumber());
            }
            if (r.getFoodId() != null)
            {
                HealthFood f = fmap.get(r.getFoodId());
                if (f != null)
                {
                    r.setFoodLibraryName(f.getFoodName());
                }
            }
        }
    }

    @Override
    public HealthDietLog selectAdminDetailById(Long logId)
    {
        HealthDietLog r = this.getById(logId);
        if (r != null)
        {
            attachRefs(Collections.singletonList(r));
        }
        return r;
    }

    @Override
    public List<HealthDietLog> selectMiniList(Long profileId, String logDate, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 60 : Math.min(limit, 200);
        LambdaQueryWrapper<HealthDietLog> w = new LambdaQueryWrapper<>();
        w.eq(HealthDietLog::getProfileId, profileId);
        if (StringUtils.hasText(logDate))
        {
            w.eq(HealthDietLog::getLogDate, logDate);
        }
        w.orderByDesc(HealthDietLog::getLogDate)
            .orderByDesc(HealthDietLog::getCreateTime)
            .orderByDesc(HealthDietLog::getLogId)
            .last("limit " + n);
        List<HealthDietLog> rows = this.list(w);
        attachRefs(rows);
        return rows;
    }

    @Override
    public HealthDietLog selectMiniOne(Long logId, Long profileId)
    {
        HealthDietLog r = this.getById(logId);
        if (r == null || !profileId.equals(r.getProfileId()))
        {
            return null;
        }
        attachRefs(Collections.singletonList(r));
        return r;
    }

    private static BigDecimal nz(BigDecimal v)
    {
        return v == null ? BigDecimal.ZERO : v;
    }

    private static BigDecimal scaleNut(BigDecimal v)
    {
        return nz(v).setScale(2, RoundingMode.HALF_UP);
    }

    private void applyFromFood(HealthDietLog row, HealthFood f, BigDecimal amountG)
    {
        BigDecimal ratio = amountG.divide(BigDecimal.valueOf(100), 8, RoundingMode.HALF_UP);
        row.setFoodName(f.getFoodName());
        row.setKcal(scaleNut(nz(f.getKcalPer100g()).multiply(ratio)));
        row.setProteinG(scaleNut(nz(f.getProteinPer100g()).multiply(ratio)));
        row.setFatG(scaleNut(nz(f.getFatPer100g()).multiply(ratio)));
        row.setCarbG(scaleNut(nz(f.getCarbPer100g()).multiply(ratio)));
    }

    @Override
    public int insertMiniLog(HealthDietLog row)
    {
        if (row.getProfileId() == null || row.getLogDate() == null || !StringUtils.hasText(row.getMealType()))
        {
            return 0;
        }
        BigDecimal amountG = row.getAmountG();
        if (amountG == null || amountG.compareTo(BigDecimal.ZERO) <= 0 || amountG.compareTo(BigDecimal.valueOf(5000)) > 0)
        {
            return 0;
        }
        if (row.getFoodId() != null)
        {
            HealthFood f = healthFoodService.selectMiniById(row.getFoodId());
            if (f == null)
            {
                return 0;
            }
            applyFromFood(row, f, amountG);
            if (!StringUtils.hasText(row.getInputSource()))
            {
                row.setInputSource("LIBRARY");
            }
        }
        else
        {
            if (!StringUtils.hasText(row.getFoodName()) || row.getKcal() == null || row.getKcal().compareTo(BigDecimal.ZERO) < 0)
            {
                return 0;
            }
            row.setKcal(scaleNut(row.getKcal()));
            row.setProteinG(scaleNut(row.getProteinG()));
            row.setFatG(scaleNut(row.getFatG()));
            row.setCarbG(scaleNut(row.getCarbG()));
            if (!StringUtils.hasText(row.getInputSource()))
            {
                row.setInputSource(StringUtils.hasText(row.getPhotoUrl()) ? "PHOTO" : "MANUAL");
            }
        }
        row.setCreateTime(new Date());
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateMiniLog(HealthDietLog row)
    {
        if (row.getLogId() == null || row.getProfileId() == null)
        {
            return 0;
        }
        HealthDietLog ex = selectMiniOne(row.getLogId(), row.getProfileId());
        if (ex == null)
        {
            return 0;
        }
        BigDecimal amountG = row.getAmountG() != null ? row.getAmountG() : ex.getAmountG();
        if (amountG == null || amountG.compareTo(BigDecimal.ZERO) <= 0 || amountG.compareTo(BigDecimal.valueOf(5000)) > 0)
        {
            return 0;
        }
        Date logDate = row.getLogDate() != null ? row.getLogDate() : ex.getLogDate();
        String meal = StringUtils.hasText(row.getMealType()) ? row.getMealType() : ex.getMealType();

        ex.setLogDate(logDate);
        ex.setMealType(meal);
        ex.setAmountG(amountG);
        if (row.getPhotoUrl() != null)
        {
            ex.setPhotoUrl(row.getPhotoUrl());
        }
        if (row.getNote() != null)
        {
            ex.setNote(row.getNote());
        }

        if (row.getFoodId() != null)
        {
            HealthFood f = healthFoodService.selectMiniById(row.getFoodId());
            if (f == null)
            {
                return 0;
            }
            ex.setFoodId(row.getFoodId());
            applyFromFood(ex, f, amountG);
            ex.setInputSource("LIBRARY");
        }
        else
        {
            ex.setFoodId(null);
            if (!StringUtils.hasText(row.getFoodName()) || row.getKcal() == null)
            {
                return 0;
            }
            ex.setFoodName(row.getFoodName());
            ex.setKcal(scaleNut(row.getKcal()));
            ex.setProteinG(scaleNut(row.getProteinG()));
            ex.setFatG(scaleNut(row.getFatG()));
            ex.setCarbG(scaleNut(row.getCarbG()));
            ex.setInputSource(StringUtils.hasText(row.getPhotoUrl()) ? "PHOTO" : "MANUAL");
        }
        return this.updateById(ex) ? 1 : 0;
    }

    @Override
    public int deleteMini(Long logId, Long profileId)
    {
        if (selectMiniOne(logId, profileId) == null)
        {
            return 0;
        }
        return this.removeById(logId) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] logIds)
    {
        return this.removeByIds(Arrays.asList(logIds)) ? 1 : 0;
    }

    private static double pct(BigDecimal part, BigDecimal target)
    {
        if (target == null || target.compareTo(BigDecimal.ZERO) <= 0)
        {
            return 0;
        }
        return part.multiply(BigDecimal.valueOf(100)).divide(target, 1, RoundingMode.HALF_UP).doubleValue();
    }

    @Override
    public Map<String, Object> summarizeDay(Long profileId, Date logDate)
    {
        HealthDietGoal goal = healthDietGoalService.selectMiniGoalOrDefault(profileId);
        LambdaQueryWrapper<HealthDietLog> w = new LambdaQueryWrapper<>();
        w.eq(HealthDietLog::getProfileId, profileId).eq(HealthDietLog::getLogDate, logDate);
        List<HealthDietLog> logs = this.list(w);

        BigDecimal totalKcal = BigDecimal.ZERO;
        BigDecimal totalP = BigDecimal.ZERO;
        BigDecimal totalF = BigDecimal.ZERO;
        BigDecimal totalC = BigDecimal.ZERO;
        Map<String, Map<String, BigDecimal>> byMeal = new LinkedHashMap<>();
        for (HealthDietLog r : logs)
        {
            totalKcal = totalKcal.add(nz(r.getKcal()));
            totalP = totalP.add(nz(r.getProteinG()));
            totalF = totalF.add(nz(r.getFatG()));
            totalC = totalC.add(nz(r.getCarbG()));
            String mt = StringUtils.hasText(r.getMealType()) ? r.getMealType() : "SNACK";
            Map<String, BigDecimal> m = byMeal.computeIfAbsent(mt, k -> {
                Map<String, BigDecimal> x = new HashMap<>();
                x.put("kcal", BigDecimal.ZERO);
                x.put("proteinG", BigDecimal.ZERO);
                x.put("fatG", BigDecimal.ZERO);
                x.put("carbG", BigDecimal.ZERO);
                return x;
            });
            m.put("kcal", m.get("kcal").add(nz(r.getKcal())));
            m.put("proteinG", m.get("proteinG").add(nz(r.getProteinG())));
            m.put("fatG", m.get("fatG").add(nz(r.getFatG())));
            m.put("carbG", m.get("carbG").add(nz(r.getCarbG())));
        }

        Map<String, Object> out = new HashMap<>();
        out.put("logDate", DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD, logDate));
        out.put("totalKcal", scaleNut(totalKcal));
        out.put("totalProteinG", scaleNut(totalP));
        out.put("totalFatG", scaleNut(totalF));
        out.put("totalCarbG", scaleNut(totalC));
        out.put("mealCount", logs.size());
        out.put("byMeal", byMeal);
        out.put("goal", goal);
        Map<String, Object> prog = new HashMap<>();
        prog.put("kcalPercent", pct(totalKcal, BigDecimal.valueOf(goal.getTargetKcal())));
        prog.put("proteinPercent", pct(totalP, goal.getTargetProteinG()));
        prog.put("fatPercent", pct(totalF, goal.getTargetFatG()));
        prog.put("carbPercent", pct(totalC, goal.getTargetCarbG()));
        out.put("progress", prog);
        return out;
    }

    @Override
    public Map<String, Object> summarizeTrend(Long profileId, int days)
    {
        int d = Math.max(3, Math.min(days <= 0 ? 7 : days, 30));
        LocalDate end = LocalDate.now();
        LocalDate start = end.minusDays(d - 1);
        List<Map<String, Object>> series = new ArrayList<>();
        BigDecimal sumK = BigDecimal.ZERO;
        int n = 0;
        for (LocalDate cur = start; !cur.isAfter(end); cur = cur.plusDays(1))
        {
            Date dd = Date.from(cur.atStartOfDay(ZoneId.systemDefault()).toInstant());
            LambdaQueryWrapper<HealthDietLog> w = new LambdaQueryWrapper<>();
            w.eq(HealthDietLog::getProfileId, profileId).eq(HealthDietLog::getLogDate, dd);
            List<HealthDietLog> logs = this.list(w);
            BigDecimal k = BigDecimal.ZERO;
            BigDecimal p = BigDecimal.ZERO;
            BigDecimal f = BigDecimal.ZERO;
            BigDecimal c = BigDecimal.ZERO;
            for (HealthDietLog r : logs)
            {
                k = k.add(nz(r.getKcal()));
                p = p.add(nz(r.getProteinG()));
                f = f.add(nz(r.getFatG()));
                c = c.add(nz(r.getCarbG()));
            }
            if (logs.size() > 0)
            {
                sumK = sumK.add(k);
                n++;
            }
            Map<String, Object> pt = new HashMap<>();
            pt.put("logDate", cur.toString());
            pt.put("kcal", scaleNut(k));
            pt.put("proteinG", scaleNut(p));
            pt.put("fatG", scaleNut(f));
            pt.put("carbG", scaleNut(c));
            pt.put("entries", logs.size());
            series.add(pt);
        }
        Map<String, Object> out = new HashMap<>();
        out.put("days", d);
        out.put("series", series);
        out.put("avgKcal", n > 0 ? scaleNut(sumK.divide(BigDecimal.valueOf(n), 4, RoundingMode.HALF_UP)) : scaleNut(BigDecimal.ZERO));
        return out;
    }
}
