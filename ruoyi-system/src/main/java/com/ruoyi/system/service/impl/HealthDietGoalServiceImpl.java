package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthDietGoal;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthDietGoalMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthDietGoalService;

@Service
public class HealthDietGoalServiceImpl extends ServiceImpl<HealthDietGoalMapper, HealthDietGoal> implements IHealthDietGoalService
{
    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Override
    public List<HealthDietGoal> selectAdminList(HealthDietGoal query)
    {
        List<Long> profileScope = null;
        if (StringUtils.hasText(query.getProfileNickName()) || StringUtils.hasText(query.getProfilePhonenumber()))
        {
            LambdaQueryWrapper<HealthUserProfile> pw = new LambdaQueryWrapper<>();
            pw.like(StringUtils.hasText(query.getProfileNickName()), HealthUserProfile::getNickName, query.getProfileNickName());
            pw.like(StringUtils.hasText(query.getProfilePhonenumber()), HealthUserProfile::getPhonenumber, query.getProfilePhonenumber());
            List<HealthUserProfile> plist = healthUserProfileMapper.selectList(pw);
            profileScope = plist.stream().map(HealthUserProfile::getProfileId).filter(Objects::nonNull).distinct().collect(Collectors.toList());
            if (profileScope.isEmpty())
            {
                return Collections.emptyList();
            }
        }
        LambdaQueryWrapper<HealthDietGoal> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            if (query.getProfileId() != null && !profileScope.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            w.in(HealthDietGoal::getProfileId, profileScope);
        }
        w.eq(query.getProfileId() != null, HealthDietGoal::getProfileId, query.getProfileId())
            .orderByDesc(HealthDietGoal::getUpdateTime)
            .orderByDesc(HealthDietGoal::getGoalId);
        List<HealthDietGoal> rows = this.list(w);
        attachProfile(rows);
        return rows;
    }

    private void attachProfile(List<HealthDietGoal> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthDietGoal::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
            new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
        Map<Long, HealthUserProfile> pmap = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        for (HealthDietGoal r : rows)
        {
            HealthUserProfile p = pmap.get(r.getProfileId());
            if (p != null)
            {
                r.setProfileNickName(p.getNickName());
                r.setProfilePhonenumber(p.getPhonenumber());
            }
        }
    }

    @Override
    public HealthDietGoal selectAdminDetailById(Long goalId)
    {
        HealthDietGoal r = this.getById(goalId);
        if (r != null)
        {
            attachProfile(Collections.singletonList(r));
        }
        return r;
    }

    @Override
    public HealthDietGoal selectMiniGoalOrDefault(Long profileId)
    {
        HealthDietGoal g = this.getOne(new LambdaQueryWrapper<HealthDietGoal>().eq(HealthDietGoal::getProfileId, profileId));
        if (g != null)
        {
            return g;
        }
        HealthDietGoal d = new HealthDietGoal();
        d.setProfileId(profileId);
        d.setTargetKcal(2000);
        d.setTargetProteinG(new BigDecimal("65"));
        d.setTargetFatG(new BigDecimal("60"));
        d.setTargetCarbG(new BigDecimal("250"));
        d.setTargetWaterMl(1700);
        return d;
    }

    @Override
    public int saveMiniGoal(HealthDietGoal row)
    {
        if (row.getProfileId() == null)
        {
            return 0;
        }
        HealthDietGoal ex = this.getOne(new LambdaQueryWrapper<HealthDietGoal>().eq(HealthDietGoal::getProfileId, row.getProfileId()));
        Date now = new Date();
        if (ex == null)
        {
            row.setUpdateTime(now);
            if (row.getTargetKcal() == null)
            {
                row.setTargetKcal(2000);
            }
            if (row.getTargetProteinG() == null)
            {
                row.setTargetProteinG(new BigDecimal("65"));
            }
            if (row.getTargetFatG() == null)
            {
                row.setTargetFatG(new BigDecimal("60"));
            }
            if (row.getTargetCarbG() == null)
            {
                row.setTargetCarbG(new BigDecimal("250"));
            }
            if (row.getTargetWaterMl() == null)
            {
                row.setTargetWaterMl(1700);
            }
            return this.save(row) ? 1 : 0;
        }
        ex.setTargetKcal(row.getTargetKcal() != null ? row.getTargetKcal() : ex.getTargetKcal());
        ex.setTargetProteinG(row.getTargetProteinG() != null ? row.getTargetProteinG() : ex.getTargetProteinG());
        ex.setTargetFatG(row.getTargetFatG() != null ? row.getTargetFatG() : ex.getTargetFatG());
        ex.setTargetCarbG(row.getTargetCarbG() != null ? row.getTargetCarbG() : ex.getTargetCarbG());
        ex.setTargetWaterMl(row.getTargetWaterMl() != null ? row.getTargetWaterMl() : ex.getTargetWaterMl());
        ex.setRemark(row.getRemark());
        ex.setUpdateTime(now);
        return this.updateById(ex) ? 1 : 0;
    }

    @Override
    public int updateAdminGoal(HealthDietGoal row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }
}
