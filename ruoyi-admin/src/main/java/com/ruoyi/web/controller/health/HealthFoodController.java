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
import com.ruoyi.system.domain.HealthFood;
import com.ruoyi.system.service.IHealthFoodService;

@RestController
@RequestMapping("/health/food")
public class HealthFoodController extends BaseController
{
    @Autowired
    private IHealthFoodService healthFoodService;

    @PreAuthorize("@ss.hasPermi('health:food:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthFood query)
    {
        startPage();
        return getDataTable(healthFoodService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:food:query')")
    @GetMapping("/{foodId}")
    public AjaxResult getInfo(@PathVariable Long foodId)
    {
        return success(healthFoodService.selectById(foodId));
    }

    @PreAuthorize("@ss.hasPermi('health:food:add')")
    @Log(title = "饮食食物库", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthFood row)
    {
        AjaxResult err = validateRow(row, false);
        if (err != null)
        {
            return err;
        }
        if (healthFoodService.existsName(row.getFoodName(), null))
        {
            return error("食物名称已存在");
        }
        row.setCreateBy(getUsername());
        return toAjax(healthFoodService.insertFood(row));
    }

    @PreAuthorize("@ss.hasPermi('health:food:edit')")
    @Log(title = "饮食食物库", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthFood row)
    {
        if (row.getFoodId() == null)
        {
            return error("食物ID不能为空");
        }
        AjaxResult err = validateRow(row, true);
        if (err != null)
        {
            return err;
        }
        if (healthFoodService.existsName(row.getFoodName(), row.getFoodId()))
        {
            return error("食物名称已存在");
        }
        row.setUpdateBy(getUsername());
        return toAjax(healthFoodService.updateFood(row));
    }

    @PreAuthorize("@ss.hasPermi('health:food:remove')")
    @Log(title = "饮食食物库", businessType = BusinessType.DELETE)
    @DeleteMapping("/{foodIds}")
    public AjaxResult remove(@PathVariable Long[] foodIds)
    {
        return toAjax(healthFoodService.deleteByIds(foodIds));
    }

    private AjaxResult validateRow(HealthFood row, boolean isUpdate)
    {
        if (!StringUtils.hasText(row.getFoodName()))
        {
            return error("食物名称不能为空");
        }
        if (!StringUtils.hasText(row.getCategory()))
        {
            return error("分类不能为空");
        }
        if (row.getKcalPer100g() == null || row.getKcalPer100g().compareTo(BigDecimal.ZERO) < 0)
        {
            return error("每100g热量不能为空且须≥0");
        }
        if (row.getDefaultPortionG() == null || row.getDefaultPortionG() <= 0)
        {
            return error("默认食用量须为正整数");
        }
        if (!StringUtils.hasText(row.getStatus()))
        {
            return error("状态不能为空");
        }
        return null;
    }
}
