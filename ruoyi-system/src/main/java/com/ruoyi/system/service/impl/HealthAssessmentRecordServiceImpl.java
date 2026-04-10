package com.ruoyi.system.service.impl;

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
import com.ruoyi.system.domain.HealthAssessmentRecord;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthAssessmentRecordMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthAssessmentRecordService;

@Service
public class HealthAssessmentRecordServiceImpl extends ServiceImpl<HealthAssessmentRecordMapper, HealthAssessmentRecord> implements IHealthAssessmentRecordService
{
    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Override
    public List<HealthAssessmentRecord> selectAdminList(HealthAssessmentRecord query)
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
        LambdaQueryWrapper<HealthAssessmentRecord> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            if (query.getProfileId() != null && !profileScope.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            w.in(HealthAssessmentRecord::getProfileId, profileScope);
        }
        w.eq(query.getProfileId() != null, HealthAssessmentRecord::getProfileId, query.getProfileId());
        w.like(StringUtils.hasText(query.getMethodName()), HealthAssessmentRecord::getMethodName, query.getMethodName())
            .eq(StringUtils.hasText(query.getResultLevel()), HealthAssessmentRecord::getResultLevel, query.getResultLevel())
            .eq(query.getMethodId() != null, HealthAssessmentRecord::getMethodId, query.getMethodId())
            .ge(StringUtils.hasText(query.getBeginCreateTime()), HealthAssessmentRecord::getCreateTime, query.getBeginCreateTime())
            .le(StringUtils.hasText(query.getEndCreateTime()), HealthAssessmentRecord::getCreateTime, query.getEndCreateTime())
            .orderByDesc(HealthAssessmentRecord::getCreateTime)
            .orderByDesc(HealthAssessmentRecord::getRecordId);
        List<HealthAssessmentRecord> rows = this.list(w);
        attachProfile(rows);
        return rows;
    }

    private void attachProfile(List<HealthAssessmentRecord> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthAssessmentRecord::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        if (pids.isEmpty())
        {
            return;
        }
        List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
            new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
        Map<Long, HealthUserProfile> map = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        for (HealthAssessmentRecord r : rows)
        {
            HealthUserProfile p = map.get(r.getProfileId());
            if (p != null)
            {
                r.setProfileNickName(p.getNickName());
                r.setProfilePhonenumber(p.getPhonenumber());
            }
        }
    }

    @Override
    public HealthAssessmentRecord selectById(Long recordId)
    {
        return this.getById(recordId);
    }

    @Override
    public HealthAssessmentRecord selectAdminDetailById(Long recordId)
    {
        HealthAssessmentRecord r = this.getById(recordId);
        if (r != null)
        {
            attachProfile(Collections.singletonList(r));
        }
        return r;
    }

    @Override
    public int insertRecord(HealthAssessmentRecord row)
    {
        if (row.getCreateTime() == null)
        {
            row.setCreateTime(new Date());
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public List<HealthAssessmentRecord> selectMiniByProfile(Long profileId, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 50 : Math.min(limit, 200);
        LambdaQueryWrapper<HealthAssessmentRecord> w = new LambdaQueryWrapper<>();
        w.eq(HealthAssessmentRecord::getProfileId, profileId)
            .orderByDesc(HealthAssessmentRecord::getCreateTime)
            .orderByDesc(HealthAssessmentRecord::getRecordId)
            .last("limit " + n);
        return this.list(w);
    }
}
