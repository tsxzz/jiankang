package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthExercise;
import com.ruoyi.system.mapper.HealthExerciseMapper;
import com.ruoyi.system.service.IHealthExerciseService;

@Service
public class HealthExerciseServiceImpl extends ServiceImpl<HealthExerciseMapper, HealthExercise> implements IHealthExerciseService
{
    @Override
    public List<HealthExercise> selectAdminList(HealthExercise query)
    {
        LambdaQueryWrapper<HealthExercise> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getExerciseName()), HealthExercise::getExerciseName, query.getExerciseName())
            .eq(StringUtils.hasText(query.getCategory()), HealthExercise::getCategory, query.getCategory())
            .eq(StringUtils.hasText(query.getStatus()), HealthExercise::getStatus, query.getStatus())
            .orderByAsc(HealthExercise::getSortNum)
            .orderByAsc(HealthExercise::getExerciseId);
        return this.list(w);
    }

    @Override
    public HealthExercise selectById(Long exerciseId)
    {
        return this.getById(exerciseId);
    }

    @Override
    public List<HealthExercise> selectMiniCatalog(String category, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 200 : Math.min(limit, 300);
        LambdaQueryWrapper<HealthExercise> w = new LambdaQueryWrapper<>();
        w.eq(HealthExercise::getStatus, "0");
        if (StringUtils.hasText(category) && !"ALL".equalsIgnoreCase(category))
        {
            w.eq(HealthExercise::getCategory, category);
        }
        w.orderByAsc(HealthExercise::getSortNum).orderByAsc(HealthExercise::getExerciseId).last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthExercise selectMiniById(Long exerciseId)
    {
        HealthExercise e = this.getById(exerciseId);
        if (e == null || !"0".equals(e.getStatus()))
        {
            return null;
        }
        return e;
    }

    @Override
    public int insertExercise(HealthExercise row)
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
        if (!StringUtils.hasText(row.getCategory()))
        {
            row.setCategory("LEISURE");
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateExercise(HealthExercise row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] exerciseIds)
    {
        return this.removeByIds(Arrays.asList(exerciseIds)) ? 1 : 0;
    }

    @Override
    public boolean existsName(String exerciseName, Long excludeId)
    {
        LambdaQueryWrapper<HealthExercise> w = new LambdaQueryWrapper<>();
        w.eq(HealthExercise::getExerciseName, exerciseName);
        if (excludeId != null)
        {
            w.ne(HealthExercise::getExerciseId, excludeId);
        }
        return this.count(w) > 0;
    }
}
