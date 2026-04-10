package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthFood;

public interface IHealthFoodService
{
    List<HealthFood> selectAdminList(HealthFood query);

    HealthFood selectById(Long foodId);

    List<HealthFood> selectMiniCatalog(String category, Integer limit);

    HealthFood selectMiniById(Long foodId);

    List<HealthFood> selectRandomForDemo(int limit);

    int insertFood(HealthFood row);

    int updateFood(HealthFood row);

    int deleteByIds(Long[] foodIds);

    boolean existsName(String foodName, Long excludeId);
}
