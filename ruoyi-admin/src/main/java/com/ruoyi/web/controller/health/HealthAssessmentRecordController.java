package com.ruoyi.web.controller.health;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.HealthAssessmentRecord;
import com.ruoyi.system.service.IHealthAssessmentRecordService;

@RestController
@RequestMapping("/health/assessmentRecord")
public class HealthAssessmentRecordController extends BaseController
{
    @Autowired
    private IHealthAssessmentRecordService assessmentRecordService;

    @PreAuthorize("@ss.hasPermi('health:assessRecord:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthAssessmentRecord query)
    {
        startPage();
        return getDataTable(assessmentRecordService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:assessRecord:query')")
    @GetMapping("/{recordId}")
    public AjaxResult getInfo(@PathVariable Long recordId)
    {
        return success(assessmentRecordService.selectAdminDetailById(recordId));
    }
}
