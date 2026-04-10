package com.ruoyi.system.service.impl;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ruoyi.system.domain.HealthNotice;
import com.ruoyi.system.mapper.HealthNoticeMapper;
import com.ruoyi.system.service.IHealthNoticeService;

/**
 * 小程序系统公告服务实现（MyBatis-Plus，无XML）
 */
@Service
public class HealthNoticeServiceImpl extends ServiceImpl<HealthNoticeMapper, HealthNotice> implements IHealthNoticeService
{
    @Override
    public List<HealthNotice> selectAdminList(HealthNotice query)
    {
        LambdaQueryWrapper<HealthNotice> wrapper = new LambdaQueryWrapper<>();
        wrapper.like(StringUtils.hasText(query.getNoticeTitle()), HealthNotice::getNoticeTitle, query.getNoticeTitle())
            .eq(StringUtils.hasText(query.getStatus()), HealthNotice::getStatus, query.getStatus())
            .orderByAsc(HealthNotice::getSortNum)
            .orderByDesc(HealthNotice::getCreateTime);
        return this.list(wrapper);
    }

    @Override
    public List<HealthNotice> selectMiniList(Integer limit)
    {
        int pageSize = (limit == null || limit <= 0) ? 5 : Math.min(limit, 100);
        LambdaQueryWrapper<HealthNotice> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(HealthNotice::getStatus, "0")
            .orderByAsc(HealthNotice::getSortNum)
            .orderByDesc(HealthNotice::getCreateTime)
            .last("limit " + pageSize);
        return this.list(wrapper);
    }

    @Override
    public HealthNotice selectMiniDetail(Long noticeId)
    {
        HealthNotice n = this.getById(noticeId);
        if (n == null || !"0".equals(n.getStatus()))
        {
            return null;
        }
        return n;
    }

    @Override
    public HealthNotice selectById(Long noticeId)
    {
        return this.getById(noticeId);
    }

    @Override
    public int insertNotice(HealthNotice notice)
    {
        Date now = new Date();
        if (notice.getCreateTime() == null)
        {
            notice.setCreateTime(now);
        }
        notice.setUpdateTime(now);
        return this.save(notice) ? 1 : 0;
    }

    @Override
    public int updateNotice(HealthNotice notice)
    {
        notice.setUpdateTime(new Date());
        return this.updateById(notice) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] noticeIds)
    {
        return this.removeByIds(Arrays.asList(noticeIds)) ? 1 : 0;
    }
}
