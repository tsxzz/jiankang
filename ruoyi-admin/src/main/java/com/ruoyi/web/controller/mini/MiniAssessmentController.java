package com.ruoyi.web.controller.mini;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.system.domain.HealthAssessmentMethod;
import com.ruoyi.system.service.IHealthAssessmentMethodService;
import com.ruoyi.system.service.IHealthAssessmentEvaluateService;
import com.ruoyi.system.service.IHealthAssessmentRecordService;
import com.ruoyi.system.service.IHealthDataService;

@Anonymous
@RestController
@RequestMapping("/mini/assessment")
public class MiniAssessmentController
{
    @Autowired
    private IHealthAssessmentMethodService assessmentMethodService;

    @Autowired
    private IHealthAssessmentEvaluateService assessmentEvaluateService;

    @Autowired
    private IHealthAssessmentRecordService assessmentRecordService;

    @Autowired
    private IHealthDataService healthDataService;

    /** 启用中的评估方法说明（不含 config，避免暴露规则细节） */
    @GetMapping("/methods")
    public AjaxResult methods()
    {
        List<HealthAssessmentMethod> list = assessmentMethodService.selectEnabledForMini();
        List<Map<String, Object>> out = new ArrayList<>();
        for (HealthAssessmentMethod m : list)
        {
            Map<String, Object> x = new HashMap<>();
            x.put("methodId", m.getMethodId());
            x.put("methodName", m.getMethodName());
            x.put("methodCode", m.getMethodCode());
            x.put("assessmentType", m.getAssessmentType());
            x.put("description", m.getDescription());
            out.add(x);
        }
        return AjaxResult.success(out);
    }

    @PostMapping("/run")
    public AjaxResult run(@RequestBody Map<String, Long> body)
    {
        Long profileId = body == null ? null : body.get("profileId");
        if (profileId == null)
        {
            return AjaxResult.error("profileId 不能为空");
        }
        Map<String, Object> data = assessmentEvaluateService.runForProfile(profileId);
        return AjaxResult.success(data);
    }

    @GetMapping("/history")
    public AjaxResult history(@RequestParam Long profileId, @RequestParam(value = "limit", required = false) Integer limit)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(assessmentRecordService.selectMiniByProfile(profileId, limit));
    }
}
