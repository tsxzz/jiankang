package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_exercise")
public class HealthExercise implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "exercise_id", type = IdType.AUTO)
    private Long exerciseId;

    private String exerciseName;

    /** AEROBIC STRENGTH FLEX BALL LEISURE */
    private String category;

    private String iconTag;

    private BigDecimal kcalPerMin;

    private Integer defaultMin;

    private String tips;

    private Integer sortNum;

    private String status;

    private String remark;

    private String createBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    private String updateBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    public Long getExerciseId()
    {
        return exerciseId;
    }

    public void setExerciseId(Long exerciseId)
    {
        this.exerciseId = exerciseId;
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

    public BigDecimal getKcalPerMin()
    {
        return kcalPerMin;
    }

    public void setKcalPerMin(BigDecimal kcalPerMin)
    {
        this.kcalPerMin = kcalPerMin;
    }

    public Integer getDefaultMin()
    {
        return defaultMin;
    }

    public void setDefaultMin(Integer defaultMin)
    {
        this.defaultMin = defaultMin;
    }

    public String getTips()
    {
        return tips;
    }

    public void setTips(String tips)
    {
        this.tips = tips;
    }

    public Integer getSortNum()
    {
        return sortNum;
    }

    public void setSortNum(Integer sortNum)
    {
        this.sortNum = sortNum;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getRemark()
    {
        return remark;
    }

    public void setRemark(String remark)
    {
        this.remark = remark;
    }

    public String getCreateBy()
    {
        return createBy;
    }

    public void setCreateBy(String createBy)
    {
        this.createBy = createBy;
    }

    public Date getCreateTime()
    {
        return createTime;
    }

    public void setCreateTime(Date createTime)
    {
        this.createTime = createTime;
    }

    public String getUpdateBy()
    {
        return updateBy;
    }

    public void setUpdateBy(String updateBy)
    {
        this.updateBy = updateBy;
    }

    public Date getUpdateTime()
    {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime)
    {
        this.updateTime = updateTime;
    }
}
