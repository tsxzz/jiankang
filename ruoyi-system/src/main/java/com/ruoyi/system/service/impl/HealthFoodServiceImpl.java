package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthFood;
import com.ruoyi.system.mapper.HealthFoodMapper;
import com.ruoyi.system.service.IHealthFoodService;

@Service
public class HealthFoodServiceImpl extends ServiceImpl<HealthFoodMapper, HealthFood> implements IHealthFoodService
{
    @Override
    public List<HealthFood> selectAdminList(HealthFood query)
    {
        LambdaQueryWrapper<HealthFood> w = new LambdaQueryWrapper<>();
        w.like(StringUtils.hasText(query.getFoodName()), HealthFood::getFoodName, query.getFoodName())
            .eq(StringUtils.hasText(query.getCategory()), HealthFood::getCategory, query.getCategory())
            .eq(StringUtils.hasText(query.getStatus()), HealthFood::getStatus, query.getStatus())
            .orderByAsc(HealthFood::getSortNum)
            .orderByAsc(HealthFood::getFoodId);
        return this.list(w);
    }

    @Override
    public HealthFood selectById(Long foodId)
    {
        return this.getById(foodId);
    }

    @Override
    public List<HealthFood> selectMiniCatalog(String category, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 300 : Math.min(limit, 400);
        LambdaQueryWrapper<HealthFood> w = new LambdaQueryWrapper<>();
        w.eq(HealthFood::getStatus, "0");
        if (StringUtils.hasText(category) && !"ALL".equalsIgnoreCase(category))
        {
            w.eq(HealthFood::getCategory, category);
        }
        w.orderByAsc(HealthFood::getSortNum).orderByAsc(HealthFood::getFoodId).last("limit " + n);
        return this.list(w);
    }

    @Override
    public HealthFood selectMiniById(Long foodId)
    {
        HealthFood f = this.getById(foodId);
        if (f == null || !"0".equals(f.getStatus()))
        {
            return null;
        }
        return f;
    }

    @Override
    public List<HealthFood> selectRandomForDemo(int limit)
    {
        int n = Math.max(1, Math.min(limit <= 0 ? 3 : limit, 10));
        return this.list(new LambdaQueryWrapper<HealthFood>()
            .eq(HealthFood::getStatus, "0")
            .last("ORDER BY RAND() LIMIT " + n));
    }

    @Override
    public int insertFood(HealthFood row)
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
            row.setCategory("OTHER");
        }
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int updateFood(HealthFood row)
    {
        row.setUpdateTime(new Date());
        return this.updateById(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] foodIds)
    {
        return this.removeByIds(Arrays.asList(foodIds)) ? 1 : 0;
    }

    @Override
    public boolean existsName(String foodName, Long excludeId)
    {
        LambdaQueryWrapper<HealthFood> w = new LambdaQueryWrapper<>();
        w.eq(HealthFood::getFoodName, foodName);
        if (excludeId != null)
        {
            w.ne(HealthFood::getFoodId, excludeId);
        }
        return this.count(w) > 0;
    }
}
