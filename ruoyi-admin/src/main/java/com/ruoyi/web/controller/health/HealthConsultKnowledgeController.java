package com.ruoyi.web.controller.health;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.HealthConsultKnowledge;
import com.ruoyi.system.service.IHealthConsultKnowledgeService;

@RestController
@RequestMapping("/health/consultKnowledge")
public class HealthConsultKnowledgeController extends BaseController
{
    @Autowired
    private IHealthConsultKnowledgeService healthConsultKnowledgeService;

    @PreAuthorize("@ss.hasPermi('health:consultKb:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthConsultKnowledge query)
    {
        startPage();
        return getDataTable(healthConsultKnowledgeService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:consultKb:query')")
    @GetMapping("/{kbId}")
    public AjaxResult getInfo(@PathVariable Long kbId)
    {
        return success(healthConsultKnowledgeService.selectById(kbId));
    }

    @PreAuthorize("@ss.hasPermi('health:consultKb:add')")
    @Log(title = "咨询知识库", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthConsultKnowledge row)
    {
        row.setCreateBy(getUsername());
        return toAjax(healthConsultKnowledgeService.insertRow(row));
    }

    @PreAuthorize("@ss.hasPermi('health:consultKb:edit')")
    @Log(title = "咨询知识库", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthConsultKnowledge row)
    {
        row.setUpdateBy(getUsername());
        return toAjax(healthConsultKnowledgeService.updateRow(row));
    }

    @PreAuthorize("@ss.hasPermi('health:consultKb:remove')")
    @Log(title = "咨询知识库", businessType = BusinessType.DELETE)
    @DeleteMapping("/{kbIds}")
    public AjaxResult remove(@PathVariable Long[] kbIds)
    {
        return toAjax(healthConsultKnowledgeService.deleteByIds(kbIds));
    }
}
