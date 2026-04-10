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
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.service.IHealthUserProfileService;

/**
 * 小程序用户档案 — 后台管理
 */
@RestController
@RequestMapping("/health/profile")
public class HealthUserProfileController extends BaseController
{
    @Autowired
    private IHealthUserProfileService healthUserProfileService;

    @PreAuthorize("@ss.hasPermi('health:profile:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthUserProfile query)
    {
        startPage();
        return getDataTable(healthUserProfileService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:profile:query')")
    @GetMapping("/{profileId}")
    public AjaxResult getInfo(@PathVariable Long profileId)
    {
        return success(healthUserProfileService.selectById(profileId));
    }

    @PreAuthorize("@ss.hasPermi('health:profile:add')")
    @Log(title = "小程序用户档案", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthUserProfile row)
    {
        row.setCreateBy(getUsername());
        return toAjax(healthUserProfileService.insertProfile(row));
    }

    @PreAuthorize("@ss.hasPermi('health:profile:edit')")
    @Log(title = "小程序用户档案", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthUserProfile row)
    {
        row.setUpdateBy(getUsername());
        return toAjax(healthUserProfileService.updateProfile(row));
    }

    @PreAuthorize("@ss.hasPermi('health:profile:remove')")
    @Log(title = "小程序用户档案", businessType = BusinessType.DELETE)
    @DeleteMapping("/{profileIds}")
    public AjaxResult remove(@PathVariable Long[] profileIds)
    {
        return toAjax(healthUserProfileService.deleteByIds(profileIds));
    }
}
