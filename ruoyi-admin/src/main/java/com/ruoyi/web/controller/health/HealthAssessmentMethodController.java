package com.ruoyi.web.controller.health;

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
import com.ruoyi.system.domain.HealthAssessmentMethod;
import com.ruoyi.system.service.IHealthAssessmentMethodService;

@RestController
@RequestMapping("/health/assessmentMethod")
public class HealthAssessmentMethodController extends BaseController
{
    @Autowired
    private IHealthAssessmentMethodService assessmentMethodService;

    @PreAuthorize("@ss.hasPermi('health:assessMethod:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthAssessmentMethod query)
    {
        startPage();
        return getDataTable(assessmentMethodService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:assessMethod:query')")
    @GetMapping("/{methodId}")
    public AjaxResult getInfo(@PathVariable Long methodId)
    {
        return success(assessmentMethodService.selectById(methodId));
    }

    @PreAuthorize("@ss.hasPermi('health:assessMethod:add')")
    @Log(title = "健康评估方法", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthAssessmentMethod row)
    {
        AjaxResult v = validate(row, null);
        if (v != null)
        {
            return v;
        }
        row.setCreateBy(getUsername());
        return toAjax(assessmentMethodService.insertMethod(row));
    }

    @PreAuthorize("@ss.hasPermi('health:assessMethod:edit')")
    @Log(title = "健康评估方法", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthAssessmentMethod row)
    {
        if (row.getMethodId() == null)
        {
            return error("方法ID不能为空");
        }
        AjaxResult v = validate(row, row.getMethodId());
        if (v != null)
        {
            return v;
        }
        row.setUpdateBy(getUsername());
        return toAjax(assessmentMethodService.updateMethod(row));
    }

    private AjaxResult validate(HealthAssessmentMethod row, Long excludeId)
    {
        if (!StringUtils.hasText(row.getMethodName()))
        {
            return error("方法名称不能为空");
        }
        if (!StringUtils.hasText(row.getMethodCode()))
        {
            return error("方法编码不能为空");
        }
        if (!StringUtils.hasText(row.getAssessmentType()))
        {
            return error("评估类型不能为空");
        }
        if (assessmentMethodService.existsMethodCode(row.getMethodCode().trim(), excludeId))
        {
            return error("方法编码已存在");
        }
        row.setMethodCode(row.getMethodCode().trim());
        return null;
    }

    @PreAuthorize("@ss.hasPermi('health:assessMethod:remove')")
    @Log(title = "健康评估方法", businessType = BusinessType.DELETE)
    @DeleteMapping("/{methodIds}")
    public AjaxResult remove(@PathVariable Long[] methodIds)
    {
        return toAjax(assessmentMethodService.deleteByIds(methodIds));
    }
}
