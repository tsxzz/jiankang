package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthConsultRecord;

public interface IHealthConsultRecordService
{
    List<HealthConsultRecord> selectAdminList(HealthConsultRecord query);

    HealthConsultRecord selectById(Long recordId);

    int replyRecord(Long recordId, String answerContent, String answerBy);

    int deleteByIds(Long[] recordIds);

    List<HealthConsultRecord> selectMiniList(Long profileId, Integer limit);

    HealthConsultRecord selectMiniOne(Long recordId, Long profileId);

    int insertFromMini(HealthConsultRecord row);
}
