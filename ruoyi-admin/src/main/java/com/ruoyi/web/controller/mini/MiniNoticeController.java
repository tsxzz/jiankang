package com.ruoyi.web.controller.mini;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.system.domain.HealthNotice;
import com.ruoyi.system.service.IHealthNoticeService;

/**
 * 小程序公告查询（匿名）
 */
@Anonymous
@RestController
@RequestMapping("/mini/notice")
public class MiniNoticeController
{
    @Autowired
    private IHealthNoticeService healthNoticeService;

    @GetMapping("/list")
    public AjaxResult list(@RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthNoticeService.selectMiniList(limit));
    }

    /**
     * 公告详情（须与 /list 分开路径，避免与路径变量冲突）
     */
    @GetMapping("/detail/{noticeId}")
    public AjaxResult detail(@PathVariable Long noticeId)
    {
        HealthNotice n = healthNoticeService.selectMiniDetail(noticeId);
        if (n == null)
        {
            return AjaxResult.error("公告不存在或已下架");
        }
        return AjaxResult.success(n);
    }
}
