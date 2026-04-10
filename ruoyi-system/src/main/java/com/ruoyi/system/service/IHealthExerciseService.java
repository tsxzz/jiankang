package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthExercise;

public interface IHealthExerciseService
{
    List<HealthExercise> selectAdminList(HealthExercise query);

    HealthExercise selectById(Long exerciseId);

    List<HealthExercise> selectMiniCatalog(String category, Integer limit);

    /** 上架项目，供打卡引用 */
    HealthExercise selectMiniById(Long exerciseId);

    int insertExercise(HealthExercise row);

    int updateExercise(HealthExercise row);

    int deleteByIds(Long[] exerciseIds);

    boolean existsName(String exerciseName, Long excludeId);
}
