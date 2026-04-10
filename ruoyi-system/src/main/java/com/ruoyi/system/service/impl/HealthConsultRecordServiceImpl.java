package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthConsultRecord;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthConsultRecordMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthConsultRecordService;
import com.ruoyi.system.service.IHealthDataService;

@Service
public class HealthConsultRecordServiceImpl extends ServiceImpl<HealthConsultRecordMapper, HealthConsultRecord> implements IHealthConsultRecordService
{
    @Autowired
    private IHealthDataService healthDataService;

    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Override
    public List<HealthConsultRecord> selectAdminList(HealthConsultRecord query)
    {
        LambdaQueryWrapper<HealthConsultRecord> w = new LambdaQueryWrapper<>();
        w.eq(query.getProfileId() != null, HealthConsultRecord::getProfileId, query.getProfileId())
            .eq(StringUtils.hasText(query.getStatus()), HealthConsultRecord::getStatus, query.getStatus())
            .like(StringUtils.hasText(query.getQuestionTitle()), HealthConsultRecord::getQuestionTitle, query.getQuestionTitle())
            .and(StringUtils.hasText(query.getKeyword()), q -> q
                .like(HealthConsultRecord::getQuestionTitle, query.getKeyword())
                .or().like(HealthConsultRecord::getQuestionContent, query.getKeyword())
                .or().like(HealthConsultRecord::getAnswerContent, query.getKeyword()))
            .orderByDesc(HealthConsultRecord::getCreateTime);
        List<HealthConsultRecord> list = this.list(w);
        fillNickNames(list);
        return list;
    }

    private void fillNickNames(List<HealthConsultRecord> list)
    {
        if (list == null || list.isEmpty())
        {
            return;
        }
        Set<Long> ids = new HashSet<>();
        for (HealthConsultRecord r : list)
        {
            if (r.getProfileId() != null)
            {
                ids.add(r.getProfileId());
            }
        }
        if (ids.isEmpty())
        {
            return;
        }
        List<HealthUserProfile> profiles = healthUserProfileMapper.selectBatchIds(ids);
        Map<Long, String> map = new HashMap<>();
        for (HealthUserProfile p : profiles)
        {
            map.put(p.getProfileId(), p.getNickName());
        }
        for (HealthConsultRecord r : list)
        {
            if (r.getProfileId() != null)
            {
                r.setNickName(map.get(r.getProfileId()));
            }
        }
    }

    @Override
    public HealthConsultRecord selectById(Long recordId)
    {
        HealthConsultRecord r = this.getById(recordId);
        if (r != null)
        {
            fillNickNames(Arrays.asList(r));
        }
        return r;
    }

    @Override
    public int replyRecord(Long recordId, String answerContent, String answerBy)
    {
        if (recordId == null || !StringUtils.hasText(answerContent))
        {
            return 0;
        }
        HealthConsultRecord r = this.getById(recordId);
        if (r == null)
        {
            return 0;
        }
        Date now = new Date();
        r.setAnswerContent(answerContent.trim());
        r.setAnswerBy(answerBy);
        r.setAnswerTime(now);
        r.setStatus("1");
        r.setUpdateTime(now);
        return this.updateById(r) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] recordIds)
    {
        return this.removeByIds(Arrays.asList(recordIds)) ? 1 : 0;
    }

    @Override
    public List<HealthConsultRecord> selectMiniList(Long profileId, Integer limit)
    {
        if (profileId == null || !healthDataService.profileExists(profileId))
        {
            return java.util.Collections.emptyList();
        }
        int n = (limit == null || limit <= 0) ? 50 : Math.min(limit, 100);
        LambdaQueryWrapper<HealthConsultRecord> w = new LambdaQueryWrapper<>();
        w.eq(HealthConsultRecord::getProfileId, profileId)
            .orderByDesc(HealthConsultRecord::getCreateTime)
            .last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthConsultRecord selectMiniOne(Long recordId, Long profileId)
    {
        if (recordId == null || profileId == null)
        {
            return null;
        }
        HealthConsultRecord r = this.getById(recordId);
        if (r == null || !profileId.equals(r.getProfileId()))
        {
            return null;
        }
        return r;
    }

    @Override
    public int insertFromMini(HealthConsultRecord row)
    {
        if (row.getProfileId() == null || !healthDataService.profileExists(row.getProfileId()))
        {
            return 0;
        }
        Date now = new Date();
        row.setCreateTime(now);
        row.setUpdateTime(now);
        row.setStatus("0");
        if (!StringUtils.hasText(row.getImageUrl()))
        {
            row.setImageUrl(null);
        }
        return this.save(row) ? 1 : 0;
    }
}
