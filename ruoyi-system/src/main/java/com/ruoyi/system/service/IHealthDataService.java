package com.ruoyi.system.service;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import com.ruoyi.system.domain.HealthData;

public interface IHealthDataService
{
    List<HealthData> selectAdminList(HealthData query);

    HealthData selectById(Long dataId);

    /** 管理端详情（含用户档案昵称、手机号） */
    HealthData selectAdminDetailById(Long dataId);

    List<HealthData> selectMiniList(Long profileId, Integer limit);

    /** 校验档案归属后查询 */
    HealthData selectMiniOne(Long dataId, Long profileId);

    int insertRow(HealthData row);

    int updateRow(HealthData row);

    /**
     * 小程序更新（显式写入 null，避免 MP 默认忽略 null 导致旧字段清不掉）
     */
    int updateMiniMeasure(Long dataId, Long profileId, Date recordDate, BigDecimal weight, Integer bpHigh, Integer bpLow, String remark);

    int deleteByIds(Long[] dataIds);

    int deleteMini(Long dataId, Long profileId);

    boolean profileExists(Long profileId);
}
