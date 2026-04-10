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
import com.ruoyi.system.domain.HealthRecommendation;
import com.ruoyi.system.service.IHealthRecommendationService;

@RestController
@RequestMapping("/health/recommendation")
public class HealthRecommendationController extends BaseController
{
    @Autowired
    private IHealthRecommendationService healthRecommendationService;

    @PreAuthorize("@ss.hasPermi('health:recommend:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthRecommendation query)
    {
        startPage();
        return getDataTable(healthRecommendationService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:recommend:query')")
    @GetMapping("/{recId}")
    public AjaxResult getInfo(@PathVariable Long recId)
    {
        return success(healthRecommendationService.selectById(recId));
    }

    @PreAuthorize("@ss.hasPermi('health:recommend:add')")
    @Log(title = "个性化建议", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthRecommendation row)
    {
        row.setCreateBy(getUsername());
        return toAjax(healthRecommendationService.insertRec(row));
    }

    @PreAuthorize("@ss.hasPermi('health:recommend:edit')")
    @Log(title = "个性化建议", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthRecommendation row)
    {
        row.setUpdateBy(getUsername());
        return toAjax(healthRecommendationService.updateRec(row));
    }

    @PreAuthorize("@ss.hasPermi('health:recommend:remove')")
    @Log(title = "个性化建议", businessType = BusinessType.DELETE)
    @DeleteMapping("/{recIds}")
    public AjaxResult remove(@PathVariable Long[] recIds)
    {
        return toAjax(healthRecommendationService.deleteByIds(recIds));
    }
}
