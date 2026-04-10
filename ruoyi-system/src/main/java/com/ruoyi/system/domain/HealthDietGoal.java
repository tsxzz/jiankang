package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_diet_goal")
public class HealthDietGoal implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "goal_id", type = IdType.AUTO)
    private Long goalId;

    private Long profileId;

    private Integer targetKcal;

    private BigDecimal targetProteinG;

    private BigDecimal targetFatG;

    private BigDecimal targetCarbG;

    private Integer targetWaterMl;

    private String remark;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    @TableField(exist = false)
    private String profileNickName;

    @TableField(exist = false)
    private String profilePhonenumber;

    public Long getGoalId()
    {
        return goalId;
    }

    public void setGoalId(Long goalId)
    {
        this.goalId = goalId;
    }

    public Long getProfileId()
    {
        return profileId;
    }

    public void setProfileId(Long profileId)
    {
        this.profileId = profileId;
    }

    public Integer getTargetKcal()
    {
        return targetKcal;
    }

    public void setTargetKcal(Integer targetKcal)
    {
        this.targetKcal = targetKcal;
    }

    public BigDecimal getTargetProteinG()
    {
        return targetProteinG;
    }

    public void setTargetProteinG(BigDecimal targetProteinG)
    {
        this.targetProteinG = targetProteinG;
    }

    public BigDecimal getTargetFatG()
    {
        return targetFatG;
    }

    public void setTargetFatG(BigDecimal targetFatG)
    {
        this.targetFatG = targetFatG;
    }

    public BigDecimal getTargetCarbG()
    {
        return targetCarbG;
    }

    public void setTargetCarbG(BigDecimal targetCarbG)
    {
        this.targetCarbG = targetCarbG;
    }

    public Integer getTargetWaterMl()
    {
        return targetWaterMl;
    }

    public void setTargetWaterMl(Integer targetWaterMl)
    {
        this.targetWaterMl = targetWaterMl;
    }

    public String getRemark()
    {
        return remark;
    }

    public void setRemark(String remark)
    {
        this.remark = remark;
    }

    public Date getUpdateTime()
    {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime)
    {
        this.updateTime = updateTime;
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
}
