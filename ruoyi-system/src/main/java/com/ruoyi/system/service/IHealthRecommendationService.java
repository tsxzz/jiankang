package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthRecommendation;

public interface IHealthRecommendationService
{
    List<HealthRecommendation> selectAdminList(HealthRecommendation query);

    HealthRecommendation selectById(Long recId);

    List<HealthRecommendation> selectMiniList(String recType, String keyword, Integer limit);

    HealthRecommendation selectMiniDetail(Long recId);

    int insertRec(HealthRecommendation row);

    int updateRec(HealthRecommendation row);

    int deleteByIds(Long[] recIds);
}
