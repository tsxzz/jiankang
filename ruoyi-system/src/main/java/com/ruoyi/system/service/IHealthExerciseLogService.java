package com.ruoyi.system.service;

import java.util.Date;
import java.util.List;
import java.util.Map;
import com.ruoyi.system.domain.HealthExerciseLog;

public interface IHealthExerciseLogService
{
    List<HealthExerciseLog> selectAdminList(HealthExerciseLog query);

    HealthExerciseLog selectById(Long logId);

    HealthExerciseLog selectAdminDetailById(Long logId);

    List<HealthExerciseLog> selectMiniByProfile(Long profileId, Integer limit);

    HealthExerciseLog selectMiniOne(Long logId, Long profileId);

    int insertMiniLog(Long profileId, Long exerciseId, Date logDate, Integer durationMin, String note);

    int deleteByIds(Long[] logIds);

    int deleteMini(Long logId, Long profileId);

    Map<String, Object> selectMiniStats(Long profileId);
}
