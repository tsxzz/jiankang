package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthUserProfileService;

@Service
public class HealthUserProfileServiceImpl extends ServiceImpl<HealthUserProfileMapper, HealthUserProfile> implements IHealthUserProfileService
{
    @Override
    public List<HealthUserProfile> selectAdminList(HealthUserProfile query)
    {
        LambdaQueryWrapper<HealthUserProfile> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getNickName()), HealthUserProfile::getNickName, query.getNickName())
            .like(StringUtils.hasText(query.getPhonenumber()), HealthUserProfile::getPhonenumber, query.getPhonenumber())
            .eq(query.getUserId() != null, HealthUserProfile::getUserId, query.getUserId())
            .orderByDesc(HealthUserProfile::getUpdateTime)
            .orderByDesc(HealthUserProfile::getProfileId);
        return this.list(w);
    }

    @Override
    public HealthUserProfile selectById(Long profileId)
    {
        return this.getById(profileId);
    }

    @Override
    public int insertProfile(HealthUserProfile row)
    {
        Date now = new Date();
        if (row.getCreateTime() == null)
        {
            row.setCreateTime(now);
        }
        row.setUpdateTime(now);
        if (!StringUtils.hasText(row.getSex()))
        {
            row.setSex("0");
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateProfile(HealthUserProfile row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] profileIds)
    {
        return this.removeByIds(Arrays.asList(profileIds)) ? 1 : 0;
    }

    @Override
    public HealthUserProfile createMiniProfile()
    {
        HealthUserProfile row = new HealthUserProfile();
        row.setNickName("健康用户");
        row.setSex("0");
        Date now = new Date();
        row.setCreateTime(now);
        row.setUpdateTime(now);
        row.setCreateBy("mini");
        row.setUpdateBy("mini");
        if (!this.save(row))
        {
            return null;
        }
        return row;
    }

    @Override
    public int updateMiniFields(Long profileId, String nickName, Integer age, String sex, String phonenumber)
    {
        LambdaUpdateWrapper<HealthUserProfile> uw = new LambdaUpdateWrapper<>();
        uw.eq(HealthUserProfile::getProfileId, profileId)
            .set(HealthUserProfile::getNickName, nickName)
            .set(HealthUserProfile::getAge, age)
            .set(HealthUserProfile::getSex, StringUtils.hasText(sex) ? sex : "0")
            .set(HealthUserProfile::getPhonenumber, phonenumber)
            .set(HealthUserProfile::getUpdateTime, new Date())
            .set(HealthUserProfile::getUpdateBy, "mini");
        return this.update(uw) ? 1 : 0;
    }
}
