package com.ruoyi.system.service;

import java.util.Date;
import java.util.List;
import java.util.Map;
import com.ruoyi.system.domain.HealthDietLog;

public interface IHealthDietLogService
{
    List<HealthDietLog> selectAdminList(HealthDietLog query);

    HealthDietLog selectAdminDetailById(Long logId);

    List<HealthDietLog> selectMiniList(Long profileId, String logDate, Integer limit);

    HealthDietLog selectMiniOne(Long logId, Long profileId);

    int insertMiniLog(HealthDietLog row);

    int updateMiniLog(HealthDietLog row);

    int deleteMini(Long logId, Long profileId);

    int deleteByIds(Long[] logIds);

    Map<String, Object> summarizeDay(Long profileId, Date logDate);

    Map<String, Object> summarizeTrend(Long profileId, int days);
}
