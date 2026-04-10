package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthDietGoal;

public interface IHealthDietGoalService
{
    List<HealthDietGoal> selectAdminList(HealthDietGoal query);

    HealthDietGoal selectAdminDetailById(Long goalId);

    HealthDietGoal selectMiniGoalOrDefault(Long profileId);

    int saveMiniGoal(HealthDietGoal row);

    int updateAdminGoal(HealthDietGoal row);
}
