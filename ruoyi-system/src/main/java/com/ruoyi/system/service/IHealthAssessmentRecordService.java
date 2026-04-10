package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthAssessmentRecord;

public interface IHealthAssessmentRecordService
{
    List<HealthAssessmentRecord> selectAdminList(HealthAssessmentRecord query);

    HealthAssessmentRecord selectById(Long recordId);

    /** 管理端详情（含用户昵称、手机号） */
    HealthAssessmentRecord selectAdminDetailById(Long recordId);

    int insertRecord(HealthAssessmentRecord row);

    List<HealthAssessmentRecord> selectMiniByProfile(Long profileId, Integer limit);
}
