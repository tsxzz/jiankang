package com.ruoyi.web.controller.mini;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.framework.config.ServerConfig;
import com.ruoyi.system.domain.HealthDietGoal;
import com.ruoyi.system.domain.HealthDietLog;
import com.ruoyi.system.domain.HealthDietReport;
import com.ruoyi.system.domain.HealthFood;
import com.ruoyi.system.service.IHealthDataService;
import com.ruoyi.system.service.IHealthDietGoalService;
import com.ruoyi.system.service.IHealthDietLogService;
import com.ruoyi.system.service.IHealthDietReportService;
import com.ruoyi.system.service.IHealthFoodService;
import com.ruoyi.system.service.IHealthRecommendationService;

@Anonymous
@RestController
@RequestMapping("/mini/diet")
public class MiniDietController
{
    @Autowired
    private IHealthFoodService healthFoodService;

    @Autowired
    private IHealthDietLogService healthDietLogService;

    @Autowired
    private IHealthDietGoalService healthDietGoalService;

    @Autowired
    private IHealthDietReportService healthDietReportService;

    @Autowired
    private IHealthDataService healthDataService;

    @Autowired
    private IHealthRecommendationService healthRecommendationService;

    @Autowired
    private ServerConfig serverConfig;

    @GetMapping("/foods")
    public AjaxResult foods(@RequestParam(value = "category", required = false) String category,
        @RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthFoodService.selectMiniCatalog(category, limit));
    }

    @PostMapping("/upload")
    public AjaxResult upload(@RequestParam("file") MultipartFile file) throws Exception
    {
        if (file == null || file.isEmpty())
        {
            return AjaxResult.error("请选择图片文件");
        }
        String filePath = RuoYiConfig.getUploadPath();
        String fileName = FileUploadUtils.upload(filePath, file);
        String url = serverConfig.getUrl() + fileName;
        AjaxResult ajax = AjaxResult.success();
        ajax.put("url", url);
        ajax.put("fileName", fileName);
        return ajax;
    }

    /**
     * 演示：保存可选图片并返回随机食物候选（未接真实识别模型）
     */
    @PostMapping("/recognize")
    public AjaxResult recognize(@RequestParam(value = "file", required = false) MultipartFile file) throws Exception
    {
        String url = null;
        if (file != null && !file.isEmpty())
        {
            String filePath = RuoYiConfig.getUploadPath();
            String fileName = FileUploadUtils.upload(filePath, file);
            url = serverConfig.getUrl() + fileName;
        }
        List<HealthFood> candidates = healthFoodService.selectRandomForDemo(4);
        Map<String, Object> data = new HashMap<>(4);
        data.put("demo", Boolean.TRUE);
        data.put("photoUrl", url);
        data.put("candidates", candidates);
        data.put("hint", "演示模式：未接入真实图像识别。图片已保存时可作为记录配图，请从候选食物中选择或手动录入。");
        return AjaxResult.success(data);
    }

    @GetMapping("/logs")
    public AjaxResult logs(@RequestParam Long profileId,
        @RequestParam(value = "logDate", required = false) String logDate,
        @RequestParam(value = "limit", required = false) Integer limit)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthDietLogService.selectMiniList(profileId, logDate, limit));
    }

    @GetMapping("/daySummary")
    public AjaxResult daySummary(@RequestParam Long profileId, @RequestParam String logDate)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        Date d = DateUtils.parseDate(logDate);
        if (d == null)
        {
            return AjaxResult.error("日期格式应为 yyyy-MM-dd");
        }
        return AjaxResult.success(healthDietLogService.summarizeDay(profileId, d));
    }

    @GetMapping("/trend")
    public AjaxResult trend(@RequestParam Long profileId, @RequestParam(value = "days", required = false) Integer days)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        int d = days == null ? 7 : days;
        return AjaxResult.success(healthDietLogService.summarizeTrend(profileId, d));
    }

    @PostMapping("/log")
    public AjaxResult addLog(@RequestBody HealthDietLog row)
    {
        AjaxResult err = validateLogPayload(row, false);
        if (err != null)
        {
            return err;
        }
        if (!healthDataService.profileExists(row.getProfileId()))
        {
            return AjaxResult.error("档案不存在，请先在「我的」完成个人信息");
        }
        if (row.getLogDate() == null)
        {
            return AjaxResult.error("用餐日期不能为空");
        }
        String ds = DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD, row.getLogDate());
        row.setLogDate(DateUtils.parseDate(ds));
        if (row.getLogDate() == null)
        {
            return AjaxResult.error("日期无效");
        }
        if (healthDietLogService.insertMiniLog(row) > 0)
        {
            return AjaxResult.success(row);
        }
        return AjaxResult.error("保存失败，请检查食物是否下架及份量是否合理");
    }

    @PutMapping("/log")
    public AjaxResult editLog(@RequestBody HealthDietLog row)
    {
        if (row.getLogId() == null)
        {
            return AjaxResult.error("记录ID不能为空");
        }
        AjaxResult err = validateLogPayload(row, true);
        if (err != null)
        {
            return err;
        }
        if (!healthDataService.profileExists(row.getProfileId()))
        {
            return AjaxResult.error("档案不存在");
        }
        if (row.getLogDate() != null)
        {
            String ds = DateUtils.parseDateToStr(DateUtils.YYYY_MM_DD, row.getLogDate());
            row.setLogDate(DateUtils.parseDate(ds));
        }
        return healthDietLogService.updateMiniLog(row) > 0 ? AjaxResult.success() : AjaxResult.error("修改失败");
    }

    private AjaxResult validateLogPayload(HealthDietLog row, boolean isUpdate)
    {
        if (row.getProfileId() == null)
        {
            return AjaxResult.error("档案ID不能为空");
        }
        if (!isUpdate && row.getLogDate() == null)
        {
            return AjaxResult.error("用餐日期不能为空");
        }
        if (!isUpdate && !validMeal(row.getMealType()))
        {
            return AjaxResult.error("餐次无效，请使用 BREAKFAST/LUNCH/DINNER/SNACK");
        }
        if (isUpdate && row.getMealType() != null && !validMeal(row.getMealType()))
        {
            return AjaxResult.error("餐次无效");
        }
        return null;
    }

    private static boolean validMeal(String m)
    {
        return "BREAKFAST".equals(m) || "LUNCH".equals(m) || "DINNER".equals(m) || "SNACK".equals(m);
    }

    @DeleteMapping("/log/{logId}")
    public AjaxResult removeLog(@PathVariable Long logId, @RequestParam Long profileId)
    {
        int n = healthDietLogService.deleteMini(logId, profileId);
        return n > 0 ? AjaxResult.success() : AjaxResult.error("删除失败或记录不存在");
    }

    @GetMapping("/goal")
    public AjaxResult goal(@RequestParam Long profileId)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthDietGoalService.selectMiniGoalOrDefault(profileId));
    }

    @PutMapping("/goal")
    public AjaxResult saveGoal(@RequestBody HealthDietGoal body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("档案ID不能为空");
        }
        if (!healthDataService.profileExists(body.getProfileId()))
        {
            return AjaxResult.error("档案不存在，请先在「我的」完成个人信息");
        }
        if (body.getTargetKcal() != null && (body.getTargetKcal() < 800 || body.getTargetKcal() > 6000))
        {
            return AjaxResult.error("日热量目标建议在 800～6000 kcal");
        }
        return healthDietGoalService.saveMiniGoal(body) > 0 ? AjaxResult.success() : AjaxResult.error("保存失败");
    }

    @GetMapping("/recommendations")
    public AjaxResult recommendations(@RequestParam(value = "limit", required = false) Integer limit)
    {
        int n = limit == null ? 20 : Math.min(limit, 50);
        return AjaxResult.success(healthRecommendationService.selectMiniList("DIET", null, n));
    }

    @GetMapping("/reports")
    public AjaxResult reports(@RequestParam Long profileId, @RequestParam(value = "limit", required = false) Integer limit)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthDietReportService.selectMiniByProfile(profileId, limit));
    }

    @PostMapping("/report")
    public AjaxResult saveReport(@RequestBody MiniDietReportBody body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("档案ID不能为空");
        }
        if (!healthDataService.profileExists(body.getProfileId()))
        {
            return AjaxResult.error("档案不存在");
        }
        if (body.getPeriodStart() == null || body.getPeriodStart().isEmpty()
            || body.getPeriodEnd() == null || body.getPeriodEnd().isEmpty())
        {
            return AjaxResult.error("统计区间不能为空");
        }
        Date ps = DateUtils.parseDate(body.getPeriodStart());
        Date pe = DateUtils.parseDate(body.getPeriodEnd());
        if (ps == null || pe == null)
        {
            return AjaxResult.error("区间日期格式应为 yyyy-MM-dd");
        }
        if (!org.springframework.util.StringUtils.hasText(body.getReportTitle()))
        {
            return AjaxResult.error("报表标题不能为空");
        }
        HealthDietReport r = new HealthDietReport();
        r.setProfileId(body.getProfileId());
        r.setPeriodStart(ps);
        r.setPeriodEnd(pe);
        r.setReportTitle(body.getReportTitle().trim());
        r.setSummaryText(body.getSummaryText());
        return healthDietReportService.insertMini(r) > 0 ? AjaxResult.success(r) : AjaxResult.error("保存失败");
    }

    @DeleteMapping("/report/{reportId}")
    public AjaxResult removeReport(@PathVariable Long reportId, @RequestParam Long profileId)
    {
        int n = healthDietReportService.deleteMini(reportId, profileId);
        return n > 0 ? AjaxResult.success() : AjaxResult.error("删除失败");
    }

    public static class MiniDietReportBody
    {
        private Long profileId;
        private String periodStart;
        private String periodEnd;
        private String reportTitle;
        private String summaryText;

        public Long getProfileId()
        {
            return profileId;
        }

        public void setProfileId(Long profileId)
        {
            this.profileId = profileId;
        }

        public String getPeriodStart()
        {
            return periodStart;
        }

        public void setPeriodStart(String periodStart)
        {
            this.periodStart = periodStart;
        }

        public String getPeriodEnd()
        {
            return periodEnd;
        }

        public void setPeriodEnd(String periodEnd)
        {
            this.periodEnd = periodEnd;
        }

        public String getReportTitle()
        {
            return reportTitle;
        }

        public void setReportTitle(String reportTitle)
        {
            this.reportTitle = reportTitle;
        }

        public String getSummaryText()
        {
            return summaryText;
        }

        public void setSummaryText(String summaryText)
        {
            this.summaryText = summaryText;
        }
    }
}
