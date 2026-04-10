package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthAssessmentMethod;

public interface IHealthAssessmentMethodService
{
    List<HealthAssessmentMethod> selectAdminList(HealthAssessmentMethod query);

    HealthAssessmentMethod selectById(Long methodId);

    int insertMethod(HealthAssessmentMethod row);

    int updateMethod(HealthAssessmentMethod row);

    int deleteByIds(Long[] methodIds);

    /** 小程序：启用方法，按排序 */
    List<HealthAssessmentMethod> selectEnabledForMini();

    boolean existsMethodCode(String methodCode, Long excludeMethodId);
}
