package com.ruoyi.web.controller.mini;

import java.util.Date;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.service.IHealthDataService;
import com.ruoyi.system.service.IHealthExerciseLogService;
import com.ruoyi.system.service.IHealthExerciseService;

@Anonymous
@RestController
@RequestMapping("/mini/exercise")
public class MiniExerciseController
{
    @Autowired
    private IHealthExerciseService healthExerciseService;

    @Autowired
    private IHealthExerciseLogService healthExerciseLogService;

    @Autowired
    private IHealthDataService healthDataService;

    @GetMapping("/catalog")
    public AjaxResult catalog(@RequestParam(value = "category", required = false) String category,
        @RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthExerciseService.selectMiniCatalog(category, limit));
    }

    @GetMapping("/detail/{exerciseId}")
    public AjaxResult detail(@PathVariable Long exerciseId)
    {
        return AjaxResult.success(healthExerciseService.selectMiniById(exerciseId));
    }

    @GetMapping("/logs")
    public AjaxResult logs(@RequestParam Long profileId, @RequestParam(value = "limit", required = false) Integer limit)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthExerciseLogService.selectMiniByProfile(profileId, limit));
    }

    @GetMapping("/stats")
    public AjaxResult stats(@RequestParam Long profileId)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthExerciseLogService.selectMiniStats(profileId));
    }

    @PostMapping("/log")
    public AjaxResult addLog(@RequestBody MiniExerciseLogBody body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("档案ID不能为空");
        }
        if (!healthDataService.profileExists(body.getProfileId()))
        {
            return AjaxResult.error("档案不存在，请先在「我的」完成个人信息");
        }
        if (body.getExerciseId() == null)
        {
            return AjaxResult.error("请选择运动项目");
        }
        if (body.getLogDate() == null || body.getLogDate().isEmpty())
        {
            return AjaxResult.error("运动日期不能为空");
        }
        Date logDate = DateUtils.parseDate(body.getLogDate());
        if (logDate == null)
        {
            return AjaxResult.error("日期格式应为 yyyy-MM-dd");
        }
        if (body.getDurationMin() == null || body.getDurationMin() <= 0)
        {
            return AjaxResult.error("时长须为正整数分钟");
        }
        int n = healthExerciseLogService.insertMiniLog(body.getProfileId(), body.getExerciseId(), logDate,
            body.getDurationMin(), body.getNote());
        return n > 0 ? AjaxResult.success() : AjaxResult.error("保存失败，请检查项目是否已下架或时长是否超限");
    }

    @DeleteMapping("/log/{logId}")
    public AjaxResult removeLog(@PathVariable Long logId, @RequestParam Long profileId)
    {
        int n = healthExerciseLogService.deleteMini(logId, profileId);
        return n > 0 ? AjaxResult.success() : AjaxResult.error("删除失败或记录不存在");
    }

    public static class MiniExerciseLogBody
    {
        private Long profileId;
        private Long exerciseId;
        private String logDate;
        private Integer durationMin;
        private String note;

        public Long getProfileId()
        {
            return profileId;
        }

        public void setProfileId(Long profileId)
        {
            this.profileId = profileId;
        }

        public Long getExerciseId()
        {
            return exerciseId;
        }

        public void setExerciseId(Long exerciseId)
        {
            this.exerciseId = exerciseId;
        }

        public String getLogDate()
        {
            return logDate;
        }

        public void setLogDate(String logDate)
        {
            this.logDate = logDate;
        }

        public Integer getDurationMin()
        {
            return durationMin;
        }

        public void setDurationMin(Integer durationMin)
        {
            this.durationMin = durationMin;
        }

        public String getNote()
        {
            return note;
        }

        public void setNote(String note)
        {
            this.note = note;
        }
    }
}
