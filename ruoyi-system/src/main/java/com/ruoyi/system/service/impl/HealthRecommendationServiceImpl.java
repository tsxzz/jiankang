package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthRecommendation;
import com.ruoyi.system.mapper.HealthRecommendationMapper;
import com.ruoyi.system.service.IHealthRecommendationService;

@Service
public class HealthRecommendationServiceImpl extends ServiceImpl<HealthRecommendationMapper, HealthRecommendation> implements IHealthRecommendationService
{
    @Override
    public List<HealthRecommendation> selectAdminList(HealthRecommendation query)
    {
        LambdaQueryWrapper<HealthRecommendation> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getRecTitle()), HealthRecommendation::getRecTitle, query.getRecTitle())
            .eq(StringUtils.hasText(query.getRecType()), HealthRecommendation::getRecType, query.getRecType())
            .eq(StringUtils.hasText(query.getStatus()), HealthRecommendation::getStatus, query.getStatus())
            .orderByAsc(HealthRecommendation::getSortNum)
            .orderByDesc(HealthRecommendation::getRecId);
        return this.list(w);
    }

    @Override
    public HealthRecommendation selectById(Long recId)
    {
        return this.getById(recId);
    }

    @Override
    public List<HealthRecommendation> selectMiniList(String recType, String keyword, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 100 : Math.min(limit, 200);
        LambdaQueryWrapper<HealthRecommendation> w = new LambdaQueryWrapper<>();
        w.eq(HealthRecommendation::getStatus, "0");
        if (StringUtils.hasText(recType) && !"ALL".equalsIgnoreCase(recType))
        {
            w.eq(HealthRecommendation::getRecType, recType);
        }
        if (StringUtils.hasText(keyword))
        {
            w.and(q -> q.like(HealthRecommendation::getRecTitle, keyword)
                .or().like(HealthRecommendation::getRecSummary, keyword)
                .or().like(HealthRecommendation::getRecContent, keyword));
        }
        w.orderByAsc(HealthRecommendation::getSortNum).orderByDesc(HealthRecommendation::getRecId).last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthRecommendation selectMiniDetail(Long recId)
    {
        HealthRecommendation r = this.getById(recId);
        if (r == null || !"0".equals(r.getStatus()))
        {
            return null;
        }
        return r;
    }

    @Override
    public int insertRec(HealthRecommendation row)
    {
        Date now = new Date();
        if (row.getCreateTime() == null)
        {
            row.setCreateTime(now);
        }
        row.setUpdateTime(now);
        if (row.getSortNum() == null)
        {
            row.setSortNum(100);
        }
        if (!StringUtils.hasText(row.getStatus()))
        {
            row.setStatus("0");
        }
        if (!StringUtils.hasText(row.getRecType()))
        {
            row.setRecType("GENERAL");
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateRec(HealthRecommendation row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] recIds)
    {
        return this.removeByIds(Arrays.asList(recIds)) ? 1 : 0;
    }
}
