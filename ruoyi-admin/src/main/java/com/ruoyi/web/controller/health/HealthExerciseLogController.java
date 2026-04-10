package com.ruoyi.web.controller.health;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.HealthExerciseLog;
import com.ruoyi.system.service.IHealthExerciseLogService;

@RestController
@RequestMapping("/health/exerciseLog")
public class HealthExerciseLogController extends BaseController
{
    @Autowired
    private IHealthExerciseLogService healthExerciseLogService;

    @PreAuthorize("@ss.hasPermi('health:exerciseLog:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthExerciseLog query)
    {
        startPage();
        return getDataTable(healthExerciseLogService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:exerciseLog:query')")
    @GetMapping("/{logId}")
    public AjaxResult getInfo(@PathVariable Long logId)
    {
        return success(healthExerciseLogService.selectAdminDetailById(logId));
    }

    @PreAuthorize("@ss.hasPermi('health:exerciseLog:remove')")
    @Log(title = "运动打卡记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{logIds}")
    public AjaxResult remove(@PathVariable Long[] logIds)
    {
        return toAjax(healthExerciseLogService.deleteByIds(logIds));
    }
}
