package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthNotice;

/**
 * 小程序系统公告服务接口
 */
public interface IHealthNoticeService
{
    /**
     * 后台管理列表
     */
    List<HealthNotice> selectAdminList(HealthNotice query);

    /**
     * 小程序公告列表（仅上架）
     */
    List<HealthNotice> selectMiniList(Integer limit);

    /**
     * 小程序公告详情（仅上架，匿名接口用）
     */
    HealthNotice selectMiniDetail(Long noticeId);

    /**
     * 详情
     */
    HealthNotice selectById(Long noticeId);

    /**
     * 新增
     */
    int insertNotice(HealthNotice notice);

    /**
     * 修改
     */
    int updateNotice(HealthNotice notice);

    /**
     * 删除
     */
    int deleteByIds(Long[] noticeIds);
}
