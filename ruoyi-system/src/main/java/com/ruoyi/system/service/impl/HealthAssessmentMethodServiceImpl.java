package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthAssessmentMethod;
import com.ruoyi.system.mapper.HealthAssessmentMethodMapper;
import com.ruoyi.system.service.IHealthAssessmentMethodService;

@Service
public class HealthAssessmentMethodServiceImpl extends ServiceImpl<HealthAssessmentMethodMapper, HealthAssessmentMethod> implements IHealthAssessmentMethodService
{
    @Override
    public List<HealthAssessmentMethod> selectAdminList(HealthAssessmentMethod query)
    {
        LambdaQueryWrapper<HealthAssessmentMethod> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getMethodName()), HealthAssessmentMethod::getMethodName, query.getMethodName())
            .like(StringUtils.hasText(query.getMethodCode()), HealthAssessmentMethod::getMethodCode, query.getMethodCode())
            .eq(StringUtils.hasText(query.getAssessmentType()), HealthAssessmentMethod::getAssessmentType, query.getAssessmentType())
            .eq(StringUtils.hasText(query.getStatus()), HealthAssessmentMethod::getStatus, query.getStatus())
            .orderByAsc(HealthAssessmentMethod::getSortNum)
            .orderByDesc(HealthAssessmentMethod::getMethodId);
        return this.list(w);
    }

    @Override
    public HealthAssessmentMethod selectById(Long methodId)
    {
        return this.getById(methodId);
    }

    @Override
    public int insertMethod(HealthAssessmentMethod row)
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
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateMethod(HealthAssessmentMethod row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] methodIds)
    {
        return this.removeByIds(Arrays.asList(methodIds)) ? 1 : 0;
    }

    @Override
    public List<HealthAssessmentMethod> selectEnabledForMini()
    {
        LambdaQueryWrapper<HealthAssessmentMethod> w = new LambdaQueryWrapper<>();
        w.eq(HealthAssessmentMethod::getStatus, "0")
            .orderByAsc(HealthAssessmentMethod::getSortNum)
            .orderByAsc(HealthAssessmentMethod::getMethodId);
        return this.list(w);
    }

    @Override
    public boolean existsMethodCode(String methodCode, Long excludeMethodId)
    {
        LambdaQueryWrapper<HealthAssessmentMethod> w = new LambdaQueryWrapper<>();
        w.eq(HealthAssessmentMethod::getMethodCode, methodCode);
        if (excludeMethodId != null)
        {
            w.ne(HealthAssessmentMethod::getMethodId, excludeMethodId);
        }
        return this.count(w) > 0;
    }
}
