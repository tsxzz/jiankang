package com.ruoyi.web.controller.health;

import java.math.BigDecimal;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.HealthDietGoal;
import com.ruoyi.system.service.IHealthDietGoalService;

@RestController
@RequestMapping("/health/dietGoal")
public class HealthDietGoalController extends BaseController
{
    @Autowired
    private IHealthDietGoalService healthDietGoalService;

    @PreAuthorize("@ss.hasPermi('health:dietGoal:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthDietGoal query)
    {
        startPage();
        return getDataTable(healthDietGoalService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:dietGoal:query')")
    @GetMapping("/{goalId}")
    public AjaxResult getInfo(@PathVariable Long goalId)
    {
        return success(healthDietGoalService.selectAdminDetailById(goalId));
    }

    @PreAuthorize("@ss.hasPermi('health:dietGoal:edit')")
    @Log(title = "饮食每日目标", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthDietGoal row)
    {
        if (row.getGoalId() == null)
        {
            return error("目标ID不能为空");
        }
        if (row.getProfileId() == null)
        {
            return error("档案ID不能为空");
        }
        if (row.getTargetKcal() == null || row.getTargetKcal() < 800 || row.getTargetKcal() > 6000)
        {
            return error("日热量目标建议在 800～6000 kcal");
        }
        if (row.getTargetProteinG() == null || row.getTargetProteinG().compareTo(BigDecimal.ZERO) <= 0)
        {
            return error("蛋白质目标须大于0");
        }
        return toAjax(healthDietGoalService.updateAdminGoal(row));
    }
}
