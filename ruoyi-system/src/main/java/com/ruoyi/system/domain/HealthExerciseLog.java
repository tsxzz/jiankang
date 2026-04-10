package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_exercise_log")
public class HealthExerciseLog implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "log_id", type = IdType.AUTO)
    private Long logId;

    private Long profileId;

    private Long exerciseId;

    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date logDate;

    private Integer durationMin;

    private BigDecimal kcalEstimated;

    private String note;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    @TableField(exist = false)
    private String profileNickName;

    @TableField(exist = false)
    private String profilePhonenumber;

    @TableField(exist = false)
    private String exerciseName;

    @TableField(exist = false)
    private String category;

    @TableField(exist = false)
    private String iconTag;

    @TableField(exist = false)
    private String beginLogDate;

    @TableField(exist = false)
    private String endLogDate;

    public Long getLogId()
    {
        return logId;
    }

    public void setLogId(Long logId)
    {
        this.logId = logId;
    }

    public Long getProfileId()
    {
        return profileId;
    }

    public void setProfileId(Long profileId)
    {
        this.profileId = profileId;
    }

    public Long getExerciseId()
    {
        return exerciseId;
    }

    public void setExerciseId(Long exerciseId)
    {
        this.exerciseId = exerciseId;
    }

    public Date getLogDate()
    {
        return logDate;
    }

    public void setLogDate(Date logDate)
    {
        this.logDate = logDate;
    }

    public Integer getDurationMin()
    {
        return durationMin;
    }

    public void setDurationMin(Integer durationMin)
    {
        this.durationMin = durationMin;
    }

    public BigDecimal getKcalEstimated()
    {
        return kcalEstimated;
    }

    public void setKcalEstimated(BigDecimal kcalEstimated)
    {
        this.kcalEstimated = kcalEstimated;
    }

    public String getNote()
    {
        return note;
    }

    public void setNote(String note)
    {
        this.note = note;
    }

    public Date getCreateTime()
    {
        return createTime;
    }

    public void setCreateTime(Date createTime)
    {
        this.createTime = createTime;
    }

    public String getProfileNickName()
    {
        return profileNickName;
    }

    public void setProfileNickName(String profileNickName)
    {
        this.profileNickName = profileNickName;
    }

    public String getProfilePhonenumber()
    {
        return profilePhonenumber;
    }

    public void setProfilePhonenumber(String profilePhonenumber)
    {
        this.profilePhonenumber = profilePhonenumber;
    }

    public String getExerciseName()
    {
        return exerciseName;
    }

    public void setExerciseName(String exerciseName)
    {
        this.exerciseName = exerciseName;
    }

    public String getCategory()
    {
        return category;
    }

    public void setCategory(String category)
    {
        this.category = category;
    }

    public String getIconTag()
    {
        return iconTag;
    }

    public void setIconTag(String iconTag)
    {
        this.iconTag = iconTag;
    }

    public String getBeginLogDate()
    {
        return beginLogDate;
    }

    public void setBeginLogDate(String beginLogDate)
    {
        this.beginLogDate = beginLogDate;
    }

    public String getEndLogDate()
    {
        return endLogDate;
    }

    public void setEndLogDate(String endLogDate)
    {
        this.endLogDate = endLogDate;
    }
}
