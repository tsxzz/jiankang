package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthDietReport;

public interface IHealthDietReportService
{
    List<HealthDietReport> selectAdminList(HealthDietReport query);

    HealthDietReport selectAdminDetailById(Long reportId);

    List<HealthDietReport> selectMiniByProfile(Long profileId, Integer limit);

    HealthDietReport selectMiniOne(Long reportId, Long profileId);

    int insertMini(HealthDietReport row);

    int deleteMini(Long reportId, Long profileId);

    int deleteByIds(Long[] reportIds);
}
