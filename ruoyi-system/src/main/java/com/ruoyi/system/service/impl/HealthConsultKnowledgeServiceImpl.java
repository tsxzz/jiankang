package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthConsultKnowledge;
import com.ruoyi.system.mapper.HealthConsultKnowledgeMapper;
import com.ruoyi.system.service.IHealthConsultKnowledgeService;

@Service
public class HealthConsultKnowledgeServiceImpl extends ServiceImpl<HealthConsultKnowledgeMapper, HealthConsultKnowledge> implements IHealthConsultKnowledgeService
{
    @Override
    public List<HealthConsultKnowledge> selectAdminList(HealthConsultKnowledge query)
    {
        LambdaQueryWrapper<HealthConsultKnowledge> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getKbTitle()), HealthConsultKnowledge::getKbTitle, query.getKbTitle())
            .eq(StringUtils.hasText(query.getKbCategory()), HealthConsultKnowledge::getKbCategory, query.getKbCategory())
            .eq(StringUtils.hasText(query.getStatus()), HealthConsultKnowledge::getStatus, query.getStatus())
            .orderByAsc(HealthConsultKnowledge::getSortNum)
            .orderByDesc(HealthConsultKnowledge::getKbId);
        return this.list(w);
    }

    @Override
    public HealthConsultKnowledge selectById(Long kbId)
    {
        return this.getById(kbId);
    }

    @Override
    public List<HealthConsultKnowledge> selectMiniList(String kbCategory, String keyword, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 100 : Math.min(limit, 200);
        LambdaQueryWrapper<HealthConsultKnowledge> w = new LambdaQueryWrapper<>();
        w.eq(HealthConsultKnowledge::getStatus, "0");
        if (StringUtils.hasText(kbCategory) && !"ALL".equalsIgnoreCase(kbCategory))
        {
            w.eq(HealthConsultKnowledge::getKbCategory, kbCategory);
        }
        if (StringUtils.hasText(keyword))
        {
            w.and(q -> q.like(HealthConsultKnowledge::getKbTitle, keyword)
                .or().like(HealthConsultKnowledge::getKbSummary, keyword)
                .or().like(HealthConsultKnowledge::getKbContent, keyword));
        }
        w.orderByAsc(HealthConsultKnowledge::getSortNum).orderByDesc(HealthConsultKnowledge::getKbId).last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthConsultKnowledge selectMiniDetail(Long kbId)
    {
        HealthConsultKnowledge r = this.getById(kbId);
        if (r == null || !"0".equals(r.getStatus()))
        {
            return null;
        }
        return r;
    }

    @Override
    public int insertRow(HealthConsultKnowledge row)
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
        if (!StringUtils.hasText(row.getKbCategory()))
        {
            row.setKbCategory("GENERAL");
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateRow(HealthConsultKnowledge row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] kbIds)
    {
        return this.removeByIds(Arrays.asList(kbIds)) ? 1 : 0;
    }
}
