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
import com.ruoyi.system.domain.HealthNotice;
import com.ruoyi.system.service.IHealthNoticeService;

/**
 * 健康系统公告后台管理接口
 */
@RestController
@RequestMapping("/health/notice")
public class HealthNoticeController extends BaseController
{
    @Autowired
    private IHealthNoticeService healthNoticeService;

    @PreAuthorize("@ss.hasPermi('health:notice:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthNotice query)
    {
        startPage();
        return getDataTable(healthNoticeService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:notice:query')")
    @GetMapping("/{noticeId}")
    public AjaxResult getInfo(@PathVariable Long noticeId)
    {
        return success(healthNoticeService.selectById(noticeId));
    }

    @PreAuthorize("@ss.hasPermi('health:notice:add')")
    @Log(title = "健康系统公告", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody HealthNotice notice)
    {
        notice.setCreateBy(getUsername());
        return toAjax(healthNoticeService.insertNotice(notice));
    }

    @PreAuthorize("@ss.hasPermi('health:notice:edit')")
    @Log(title = "健康系统公告", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody HealthNotice notice)
    {
        notice.setUpdateBy(getUsername());
        return toAjax(healthNoticeService.updateNotice(notice));
    }

    @PreAuthorize("@ss.hasPermi('health:notice:remove')")
    @Log(title = "健康系统公告", businessType = BusinessType.DELETE)
    @DeleteMapping("/{noticeIds}")
    public AjaxResult remove(@PathVariable Long[] noticeIds)
    {
        return toAjax(healthNoticeService.deleteByIds(noticeIds));
    }
}
