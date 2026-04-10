package com.ruoyi.system.service;

import java.util.Map;

/**
 * 按档案执行已启用的健康评估方法并落库
 */
public interface IHealthAssessmentEvaluateService
{
    Map<String, Object> runForProfile(Long profileId);
}
