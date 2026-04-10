package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.temporal.TemporalAdjusters;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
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
import com.ruoyi.system.domain.HealthExercise;
import com.ruoyi.system.domain.HealthExerciseLog;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.mapper.HealthExerciseLogMapper;
import com.ruoyi.system.mapper.HealthExerciseMapper;
import com.ruoyi.system.mapper.HealthUserProfileMapper;
import com.ruoyi.system.service.IHealthExerciseLogService;
import com.ruoyi.system.service.IHealthExerciseService;

@Service
public class HealthExerciseLogServiceImpl extends ServiceImpl<HealthExerciseLogMapper, HealthExerciseLog> implements IHealthExerciseLogService
{
    @Autowired
    private HealthUserProfileMapper healthUserProfileMapper;

    @Autowired
    private HealthExerciseMapper healthExerciseMapper;

    @Autowired
    private IHealthExerciseService healthExerciseService;

    @Override
    public List<HealthExerciseLog> selectAdminList(HealthExerciseLog query)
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
        LambdaQueryWrapper<HealthExerciseLog> w = new LambdaQueryWrapper<>();
        if (profileScope != null)
        {
            if (query.getProfileId() != null && !profileScope.contains(query.getProfileId()))
            {
                return Collections.emptyList();
            }
            w.in(HealthExerciseLog::getProfileId, profileScope);
        }
        w.eq(query.getProfileId() != null, HealthExerciseLog::getProfileId, query.getProfileId())
            .eq(query.getExerciseId() != null, HealthExerciseLog::getExerciseId, query.getExerciseId())
            .ge(StringUtils.hasText(query.getBeginLogDate()), HealthExerciseLog::getLogDate, query.getBeginLogDate())
            .le(StringUtils.hasText(query.getEndLogDate()), HealthExerciseLog::getLogDate, query.getEndLogDate())
            .orderByDesc(HealthExerciseLog::getLogDate)
            .orderByDesc(HealthExerciseLog::getCreateTime)
            .orderByDesc(HealthExerciseLog::getLogId);
        List<HealthExerciseLog> rows = this.list(w);
        attachRefs(rows);
        return rows;
    }

    private void attachRefs(List<HealthExerciseLog> rows)
    {
        if (rows == null || rows.isEmpty())
        {
            return;
        }
        Set<Long> pids = rows.stream().map(HealthExerciseLog::getProfileId).filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> eids = rows.stream().map(HealthExerciseLog::getExerciseId).filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, HealthUserProfile> pmap = Collections.emptyMap();
        if (!pids.isEmpty())
        {
            List<HealthUserProfile> plist = healthUserProfileMapper.selectList(
                new LambdaQueryWrapper<HealthUserProfile>().in(HealthUserProfile::getProfileId, pids));
            pmap = plist.stream().collect(Collectors.toMap(HealthUserProfile::getProfileId, Function.identity(), (a, b) -> a));
        }
        Map<Long, HealthExercise> emap = Collections.emptyMap();
        if (!eids.isEmpty())
        {
            List<HealthExercise> elist = healthExerciseMapper.selectList(
                new LambdaQueryWrapper<HealthExercise>().in(HealthExercise::getExerciseId, eids));
            emap = elist.stream().collect(Collectors.toMap(HealthExercise::getExerciseId, Function.identity(), (a, b) -> a));
        }
        for (HealthExerciseLog r : rows)
        {
            HealthUserProfile p = pmap.get(r.getProfileId());
            if (p != null)
            {
                r.setProfileNickName(p.getNickName());
                r.setProfilePhonenumber(p.getPhonenumber());
            }
            HealthExercise e = emap.get(r.getExerciseId());
            if (e != null)
            {
                r.setExerciseName(e.getExerciseName());
                r.setCategory(e.getCategory());
                r.setIconTag(e.getIconTag());
            }
        }
    }

    @Override
    public HealthExerciseLog selectById(Long logId)
    {
        return this.getById(logId);
    }

    @Override
    public HealthExerciseLog selectAdminDetailById(Long logId)
    {
        HealthExerciseLog r = this.getById(logId);
        if (r != null)
        {
            attachRefs(Collections.singletonList(r));
        }
        return r;
    }

    @Override
    public List<HealthExerciseLog> selectMiniByProfile(Long profileId, Integer limit)
    {
        int n = (limit == null || limit <= 0) ? 80 : Math.min(limit, 200);
        LambdaQueryWrapper<HealthExerciseLog> w = new LambdaQueryWrapper<>();
        w.eq(HealthExerciseLog::getProfileId, profileId)
            .orderByDesc(HealthExerciseLog::getLogDate)
            .orderByDesc(HealthExerciseLog::getLogId)
            .last("limit " + n);
        List<HealthExerciseLog> rows = this.list(w);
        attachRefs(rows);
        return rows;
    }

    @Override
    public HealthExerciseLog selectMiniOne(Long logId, Long profileId)
    {
        HealthExerciseLog r = this.getById(logId);
        if (r == null || !profileId.equals(r.getProfileId()))
        {
            return null;
        }
        attachRefs(Collections.singletonList(r));
        return r;
    }

    @Override
    public int insertMiniLog(Long profileId, Long exerciseId, Date logDate, Integer durationMin, String note)
    {
        HealthExercise ex = healthExerciseService.selectMiniById(exerciseId);
        if (ex == null || logDate == null || durationMin == null || durationMin <= 0 || durationMin > 600)
        {
            return 0;
        }
        BigDecimal kcal = BigDecimal.ZERO;
        if (ex.getKcalPerMin() != null)
        {
            kcal = ex.getKcalPerMin().multiply(BigDecimal.valueOf(durationMin)).setScale(2, RoundingMode.HALF_UP);
        }
        HealthExerciseLog row = new HealthExerciseLog();
        row.setProfileId(profileId);
        row.setExerciseId(exerciseId);
        row.setLogDate(logDate);
        row.setDurationMin(durationMin);
        row.setKcalEstimated(kcal);
        row.setNote(note);
        row.setCreateTime(new Date());
        return this.save(row) ? 1 : 0;
    }

    @Override
    public int deleteByIds(Long[] logIds)
    {
        return this.removeByIds(Arrays.asList(logIds)) ? 1 : 0;
    }

    @Override
    public int deleteMini(Long logId, Long profileId)
    {
        if (selectMiniOne(logId, profileId) == null)
        {
            return 0;
        }
        return this.removeById(logId) ? 1 : 0;
    }

    @Override
    public Map<String, Object> selectMiniStats(Long profileId)
    {
        Map<String, Object> m = new HashMap<>();
        LocalDate today = LocalDate.now();
        LocalDate weekStart = today.with(TemporalAdjusters.previousOrSame(java.time.DayOfWeek.MONDAY));
        LocalDate monthStart = today.with(TemporalAdjusters.firstDayOfMonth());
        LocalDate day7 = today.minusDays(6);
        Date dWeek = Date.from(weekStart.atStartOfDay(ZoneId.systemDefault()).toInstant());
        Date dMonth = Date.from(monthStart.atStartOfDay(ZoneId.systemDefault()).toInstant());
        Date d7 = Date.from(day7.atStartOfDay(ZoneId.systemDefault()).toInstant());

        List<HealthExerciseLog> allRecent = this.list(new LambdaQueryWrapper<HealthExerciseLog>()
            .eq(HealthExerciseLog::getProfileId, profileId)
            .ge(HealthExerciseLog::getLogDate, d7));

        List<HealthExerciseLog> weekRows = this.list(new LambdaQueryWrapper<HealthExerciseLog>()
            .eq(HealthExerciseLog::getProfileId, profileId).ge(HealthExerciseLog::getLogDate, dWeek));
        List<HealthExerciseLog> monthRows = this.list(new LambdaQueryWrapper<HealthExerciseLog>()
            .eq(HealthExerciseLog::getProfileId, profileId).ge(HealthExerciseLog::getLogDate, dMonth));

        int weekMin = weekRows.stream().mapToInt(HealthExerciseLog::getDurationMin).sum();
        int monthMin = monthRows.stream().mapToInt(HealthExerciseLog::getDurationMin).sum();
        BigDecimal weekKcal = weekRows.stream()
            .map(HealthExerciseLog::getKcalEstimated)
            .filter(Objects::nonNull)
            .reduce(BigDecimal.ZERO, BigDecimal::add)
            .setScale(1, RoundingMode.HALF_UP);
        m.put("weekMinutes", weekMin);
        m.put("monthMinutes", monthMin);
        m.put("weekKcalEstimated", weekKcal);
        m.put("logCount7d", allRecent.size());
        return m;
    }
}
