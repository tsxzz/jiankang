package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthConsultKnowledge;

public interface IHealthConsultKnowledgeService
{
    List<HealthConsultKnowledge> selectAdminList(HealthConsultKnowledge query);

    HealthConsultKnowledge selectById(Long kbId);

    List<HealthConsultKnowledge> selectMiniList(String kbCategory, String keyword, Integer limit);

    HealthConsultKnowledge selectMiniDetail(Long kbId);

    int insertRow(HealthConsultKnowledge row);

    int updateRow(HealthConsultKnowledge row);

    int deleteByIds(Long[] kbIds);
}
