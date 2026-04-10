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
import com.ruoyi.system.domain.HealthData;
import com.ruoyi.system.service.IHealthDataService;

@RestController
@RequestMapping("/health/data")
public class HealthDataController extends BaseController
{
    @Autowired
    private IHealthDataService healthDataService;

    @PreAuthorize("@ss.hasPermi('health:data:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthData query)
    {
        startPage();
        return getDataTable(healthDataService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:data:query')")
    @GetMapping("/{dataId}")
    public AjaxResult getInfo(@PathVariable Long dataId)
    {
        return success(healthDataService.selectAdminDetailById(dataId));
    }

    @PreAuthorize("@ss.hasPermi('health:data:add')")
    @Log(title = "小程序健康数据", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthData row)
    {
        if (row.getProfileId() == null)
        {
            return error("档案ID不能为空");
        }
        if (!healthDataService.profileExists(row.getProfileId()))
        {
            return error("档案不存在，请先维护用户档案");
        }
        if (row.getRecordDate() == null)
        {
            return error("测量日期不能为空");
        }
        row.setCreateBy(getUsername());
        return toAjax(healthDataService.insertRow(row));
    }

    @PreAuthorize("@ss.hasPermi('health:data:edit')")
    @Log(title = "小程序健康数据", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthData row)
    {
        if (!healthDataService.profileExists(row.getProfileId()))
        {
            return error("档案不存在");
        }
        row.setUpdateBy(getUsername());
        return toAjax(healthDataService.updateRow(row));
    }

    @PreAuthorize("@ss.hasPermi('health:data:remove')")
    @Log(title = "小程序健康数据", businessType = BusinessType.DELETE)
    @DeleteMapping("/{dataIds}")
    public AjaxResult remove(@PathVariable Long[] dataIds)
    {
        return toAjax(healthDataService.deleteByIds(dataIds));
    }
}
