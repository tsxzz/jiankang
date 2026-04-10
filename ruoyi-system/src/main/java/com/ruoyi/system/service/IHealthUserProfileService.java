package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.HealthUserProfile;

/**
 * 小程序用户档案
 */
public interface IHealthUserProfileService
{
    List<HealthUserProfile> selectAdminList(HealthUserProfile query);

    HealthUserProfile selectById(Long profileId);

    int insertProfile(HealthUserProfile row);

    int updateProfile(HealthUserProfile row);

    int deleteByIds(Long[] profileIds);

    /**
     * 小程序匿名：新建一条档案并返回
     */
    HealthUserProfile createMiniProfile();

    /**
     * 小程序匿名：按主键更新（仅允许部分字段）
     */
    int updateMiniFields(Long profileId, String nickName, Integer age, String sex, String phonenumber);
}
