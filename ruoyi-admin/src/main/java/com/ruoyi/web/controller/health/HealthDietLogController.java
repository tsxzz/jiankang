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
import com.ruoyi.system.domain.HealthDietLog;
import com.ruoyi.system.service.IHealthDietLogService;

@RestController
@RequestMapping("/health/dietLog")
public class HealthDietLogController extends BaseController
{
    @Autowired
    private IHealthDietLogService healthDietLogService;

    @PreAuthorize("@ss.hasPermi('health:dietLog:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthDietLog query)
    {
        startPage();
        return getDataTable(healthDietLogService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:dietLog:query')")
    @GetMapping("/{logId}")
    public AjaxResult getInfo(@PathVariable Long logId)
    {
        return success(healthDietLogService.selectAdminDetailById(logId));
    }

    @PreAuthorize("@ss.hasPermi('health:dietLog:remove')")
    @Log(title = "饮食打卡记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{logIds}")
    public AjaxResult remove(@PathVariable Long[] logIds)
    {
        return toAjax(healthDietLogService.deleteByIds(logIds));
    }
}
