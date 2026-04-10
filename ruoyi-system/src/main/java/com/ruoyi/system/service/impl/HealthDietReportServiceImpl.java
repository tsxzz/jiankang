package com.ruoyi.system.service.impl;

import java.util.Arrays;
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
import com.ruoyi.system.domain.HealthDietReport;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthDietReportMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthDietReportService;

@Service
public class HealthDietReportServiceImpl extends ServiceImpl<HealthDietReportMapper, HealthDietReport> implements IHealthDietReportService
{
    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Override
    public List<HealthDietReport> selectAdminList(HealthDietReport query)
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
        LambdaQueryWrapper<HealthDietReport> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            if (query.getProfileId() != null && !profileScope.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            w.in(HealthDietReport::getProfileId, profileScope);
        }
        w.eq(query.getProfileId() != null, HealthDietReport::getProfileId, query.getProfileId())
            .ge(StringUtils.hasText(query.getBeginCreateTime()), HealthDietReport::getCreateTime, query.getBeginCreateTime())
            .le(StringUtils.hasText(query.getEndCreateTime()), HealthDietReport::getCreateTime, query.getEndCreateTime())
            .orderByDesc(HealthDietReport::getCreateTime)
            .orderByDesc(HealthDietReport::getReportId);
        List<HealthDietReport> rows = this.list(w);
        attachProfile(rows);
        return rows;
    }

    private void attachProfile(List<HealthDietReport> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthDietReport::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
            new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
        Map<Long, HealthUserProfile> pmap = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        for (HealthDietReport r : rows)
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
    public HealthDietReport selectAdminDetailById(Long reportId)
    {
        HealthDietReport r = this.getById(reportId);
        if (r != null)
        {
            attachProfile(Collections.singletonList(r));
        }
        return r;
    }

    @Override
    public List<HealthDietReport> selectMiniByProfile(Long profileId, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 50 : Math.min(limit, 100);
        LambdaQueryWrapper<HealthDietReport> w = new LambdaQueryWrapper<>();
        w.eq(HealthDietReport::getProfileId, profileId)
            .orderByDesc(HealthDietReport::getCreateTime)
            .orderByDesc(HealthDietReport::getReportId)
            .last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthDietReport selectMiniOne(Long reportId, Long profileId)
    {
        HealthDietReport r = this.getById(reportId);
        if (r == null || !profileId.equals(r.getProfileId()))
        {
            return null;
        }
        return r;
    }

    @Override
    public int insertMini(HealthDietReport row)
    {
        row.setCreateTime(new Date());
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int deleteMini(Long reportId, Long profileId)
    {
        if (selectMiniOne(reportId, profileId) == null)
        {
            return 0;
        }
        return this.removeById(reportId) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] reportIds)
    {
        return this.removeByIds(Arrays.asList(reportIds)) ? 1 : 0;
    }
}
