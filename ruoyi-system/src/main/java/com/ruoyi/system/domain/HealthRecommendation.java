package com.ruoyi.system.domain;

import java.io.Serializable;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_recommendation")
public class HealthRecommendation implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "rec_id", type = IdType.AUTO)
    private Long recId;

    private String recTitle;

    private String recSummary;

    private String recContent;

    /** DIET SPORT REST GENERAL */
    private String recType;

    private Integer sortNum;

    private String status;

    private String remark;

    private String createBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    private String updateBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    @TableField(exist = false)
    private String keyword;

    public Long getRecId()
    {
        return recId;
    }

    public void setRecId(Long recId)
    {
        this.recId = recId;
    }

    public String getRecTitle()
    {
        return recTitle;
    }

    public void setRecTitle(String recTitle)
    {
        this.recTitle = recTitle;
    }

    public String getRecSummary()
    {
        return recSummary;
    }

    public void setRecSummary(String recSummary)
    {
        this.recSummary = recSummary;
    }

    public String getRecContent()
    {
        return recContent;
    }

    public void setRecContent(String recContent)
    {
        this.recContent = recContent;
    }

    public String getRecType()
    {
        return recType;
    }

    public void setRecType(String recType)
    {
        this.recType = recType;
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

    public String getKeyword()
    {
        return keyword;
    }

    public void setKeyword(String keyword)
    {
        this.keyword = keyword;
    }
}
