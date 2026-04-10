package com.ruoyi.web.controller.health;

import java.math.BigDecimal;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.util.StringUtils;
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
import com.ruoyi.system.domain.HealthExercise;
import com.ruoyi.system.service.IHealthExerciseService;

@RestController
@RequestMapping("/health/exercise")
public class HealthExerciseController extends BaseController
{
    @Autowired
    private IHealthExerciseService healthExerciseService;

    @PreAuthorize("@ss.hasPermi('health:exercise:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthExercise query)
    {
        startPage();
        return getDataTable(healthExerciseService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:exercise:query')")
    @GetMapping("/{exerciseId}")
    public AjaxResult getInfo(@PathVariable Long exerciseId)
    {
        return success(healthExerciseService.selectById(exerciseId));
    }

    @PreAuthorize("@ss.hasPermi('health:exercise:add')")
    @Log(title = "运动项目库", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthExercise row)
    {
        AjaxResult err = validateRow(row, false);
        if (err != null)
        {
            return err;
        }
        if (healthExerciseService.existsName(row.getExerciseName(), null))
        {
            return error("运动名称已存在");
        }
        row.setCreateBy(getUsername());
        return toAjax(healthExerciseService.insertExercise(row));
    }

    @PreAuthorize("@ss.hasPermi('health:exercise:edit')")
    @Log(title = "运动项目库", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthExercise row)
    {
        if (row.getExerciseId() == null)
        {
            return error("项目ID不能为空");
        }
        AjaxResult err = validateRow(row, true);
        if (err != null)
        {
            return err;
        }
        if (healthExerciseService.existsName(row.getExerciseName(), row.getExerciseId()))
        {
            return error("运动名称已存在");
        }
        row.setUpdateBy(getUsername());
        return toAjax(healthExerciseService.updateExercise(row));
    }

    @PreAuthorize("@ss.hasPermi('health:exercise:remove')")
    @Log(title = "运动项目库", businessType = BusinessType.DELETE)
    @DeleteMapping("/{exerciseIds}")
    public AjaxResult remove(@PathVariable Long[] exerciseIds)
    {
        return toAjax(healthExerciseService.deleteByIds(exerciseIds));
    }

    private AjaxResult validateRow(HealthExercise row, boolean isUpdate)
    {
        if (!StringUtils.hasText(row.getExerciseName()))
        {
            return error("运动名称不能为空");
        }
        if (!StringUtils.hasText(row.getCategory()))
        {
            return error("分类不能为空");
        }
        if (row.getKcalPerMin() == null)
        {
            return error("每分钟消耗参考不能为空");
        }
        if (row.getKcalPerMin().compareTo(BigDecimal.ZERO) < 0)
        {
            return error("每分钟消耗不能为负");
        }
        if (row.getDefaultMin() == null || row.getDefaultMin() <= 0)
        {
            return error("推荐时长须为正整数");
        }
        if (!StringUtils.hasText(row.getStatus()))
        {
            return error("状态不能为空");
        }
        return null;
    }
}
