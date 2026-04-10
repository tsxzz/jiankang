package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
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
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthData;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthDataMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthDataService;
import com.ruoyi.system.service.IHealthUserProfileService;

@Service
public class HealthDataServiceImpl extends ServiceImpl<HealthDataMapper, HealthData> implements IHealthDataService
{
    @Autowired
    private IHealthUserProfileService healthUserProfileService;

    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Override
    public List<HealthData> selectAdminList(HealthData query)
    {
        List<Long> profileScope = resolveProfileIdScope(query);
        if (profileScope != null && profileScope.isEmpty())
        {
            return Collections.emptyList();
        }
        LambdaQueryWrapper<HealthData> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            w.in(HealthData::getProfileId, profileScope);
        }
        else
        {
            w.eq(query.getProfileId() != null, HealthData::getProfileId, query.getProfileId());
        }
        w.ge(StringUtils.hasText(query.getBeginRecordDate()), HealthData::getRecordDate, query.getBeginRecordDate())
            .le(StringUtils.hasText(query.getEndRecordDate()), HealthData::getRecordDate, query.getEndRecordDate())
            .orderByDesc(HealthData::getRecordDate)
            .orderByDesc(HealthData::getDataId);
        List<HealthData> rows = this.list(w);
        attachProfileInfo(rows);
        return rows;
    }

    /**
     * 按用户昵称、手机号筛选时，解析出档案 ID 列表；null 表示不按用户维度限制（仍可按 profileId 精确查）
     */
    private List<Long> resolveProfileIdScope(HealthData query)
    {
        boolean byNick = StringUtils.hasText(query.getProfileNickName());
        boolean byPhone = StringUtils.hasText(query.getProfilePhonenumber());
        if (!byNick && !byPhone)
        {
            return null;
        }
        LambdaQueryWrapper<HealthUserProfile> pw = new LambdaQueryWrapper<>();
        pw.like(byNick, HealthUserProfile::getNickName, query.getProfileNickName());
        pw.like(byPhone, HealthUserProfile::getPhonenumber, query.getProfilePhonenumber());
        List<HealthUserProfile> plist = healthUserProfileMapper.selectList(pw);
        List<Long> ids = plist.stream().map(HealthUserProfile::getProfileId).filter(Objects::nonNull).distinct().collect(Collectors.toList());
        if (query.getProfileId() != null)
        {
            if (!ids.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            return Collections.singletonList(query.getProfileId());
        }
        return ids;
    }

    private void attachProfileInfo(List<HealthData> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthData::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        if (pids.isEmpty())
        {
            return;
        }
        List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
            new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
        Map<Long, HealthUserProfile> pmap = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        for (HealthData d : rows)
        {
            HealthUserProfile p = pmap.get(d.getProfileId());
            if (p != null)
            {
                d.setProfileNickName(p.getNickName());
                d.setProfilePhonenumber(p.getPhonenumber());
            }
        }
    }

    @Override
    public HealthData selectById(Long dataId)
    {
        return this.getById(dataId);
    }

    @Override
    public HealthData selectAdminDetailById(Long dataId)
    {
        HealthData row = this.getById(dataId);
        if (row == null)
        {
            return null;
        }
        attachProfileInfo(Collections.singletonList(row));
        return row;
    }

    @Override
    public List<HealthData> selectMiniList(Long profileId, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 100 : Math.min(limit, 500);
        LambdaQueryWrapper<HealthData> w = new LambdaQueryWrapper<>();
        w.eq(HealthData::getProfileId, profileId)
            .orderByDesc(HealthData::getRecordDate)
            .orderByDesc(HealthData::getDataId)
            .last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthData selectMiniOne(Long dataId, Long profileId)
    {
        HealthData row = this.getById(dataId);
        if (row == null || !profileId.equals(row.getProfileId()))
        {
            return null;
        }
        return row;
    }

    @Override
    public int insertRow(HealthData row)
    {
        Date now = new Date();
        if (row.getCreateTime() == null)
        {
            row.setCreateTime(now);
        }
        row.setUpdateTime(now);
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateRow(HealthData row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int updateMiniMeasure(Long dataId, Long profileId, Date recordDate, BigDecimal weight, Integer bpHigh, Integer bpLow, String remark)
    {
        if (selectMiniOne(dataId, profileId) == null)
        {
            return 0;
        }
        LambdaUpdateWrapper<HealthData> uw = new LambdaUpdateWrapper<>();
        uw.eq(HealthData::getDataId, dataId)
            .set(HealthData::getRecordDate, recordDate)
            .set(HealthData::getWeight, weight)
            .set(HealthData::getBpHigh, bpHigh)
            .set(HealthData::getBpLow, bpLow)
            .set(HealthData::getRemark, remark)
            .set(HealthData::getUpdateTime, new Date())
            .set(HealthData::getUpdateBy, "mini");
        return this.update(uw) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] dataIds)
    {
        return this.removeByIds(Arrays.asList(dataIds)) ? 1 : 0;
    }

    @Override
    public int deleteMini(Long dataId, Long profileId)
    {
        HealthData row = selectMiniOne(dataId, profileId);
        if (row == null)
        {
            return 0;
        }
        return this.removeById(dataId) ? 1 : 0;
    }

    @Override
    public boolean profileExists(Long profileId)
    {
        if (profileId == null)
        {
            return false;
        }
        HealthUserProfile p = healthUserProfileService.selectById(profileId);
        return p != null;
    }
}
