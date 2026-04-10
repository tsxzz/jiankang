package com.ruoyi.web.controller.mini;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.system.domain.HealthRecommendation;
import com.ruoyi.system.service.IHealthRecommendationService;

@Anonymous
@RestController
@RequestMapping("/mini/recommendation")
public class MiniRecommendationController
{
    @Autowired
    private IHealthRecommendationService healthRecommendationService;

    @GetMapping("/list")
    public AjaxResult list(
        @RequestParam(value = "recType", required = false) String recType,
        @RequestParam(value = "keyword", required = false) String keyword,
        @RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthRecommendationService.selectMiniList(recType, keyword, limit));
    }

    @GetMapping("/detail/{recId}")
    public AjaxResult detail(@PathVariable Long recId)
    {
        HealthRecommendation r = healthRecommendationService.selectMiniDetail(recId);
        if (r == null)
        {
            return AjaxResult.error("建议不存在或已下架");
        }
        return AjaxResult.success(r);
    }
}
