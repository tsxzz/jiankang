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
import com.ruoyi.system.domain.HealthDietReport;
import com.ruoyi.system.service.IHealthDietReportService;

@RestController
@RequestMapping("/health/dietReport")
public class HealthDietReportController extends BaseController
{
    @Autowired
    private IHealthDietReportService healthDietReportService;

    @PreAuthorize("@ss.hasPermi('health:dietReport:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthDietReport query)
    {
        startPage();
        return getDataTable(healthDietReportService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:dietReport:query')")
    @GetMapping("/{reportId}")
    public AjaxResult getInfo(@PathVariable Long reportId)
    {
        return success(healthDietReportService.selectAdminDetailById(reportId));
    }

    @PreAuthorize("@ss.hasPermi('health:dietReport:remove')")
    @Log(title = "饮食报表快照", businessType = BusinessType.DELETE)
    @DeleteMapping("/{reportIds}")
    public AjaxResult remove(@PathVariable Long[] reportIds)
    {
        return toAjax(healthDietReportService.deleteByIds(reportIds));
    }
}
