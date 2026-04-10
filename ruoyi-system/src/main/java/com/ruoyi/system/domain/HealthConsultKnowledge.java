package com.ruoyi.system.domain;

import java.io.Serializable;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_consult_knowledge")
public class HealthConsultKnowledge implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "kb_id", type = IdType.AUTO)
    private Long kbId;

    private String kbTitle;

    private String kbSummary;

    private String kbContent;

    /** GENERAL NUTRITION DISEASE LIFESTYLE */
    private String kbCategory;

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

    public Long getKbId()
    {
        return kbId;
    }

    public void setKbId(Long kbId)
    {
        this.kbId = kbId;
    }

    public String getKbTitle()
    {
        return kbTitle;
    }

    public void setKbTitle(String kbTitle)
    {
        this.kbTitle = kbTitle;
    }

    public String getKbSummary()
    {
        return kbSummary;
    }

    public void setKbSummary(String kbSummary)
    {
        this.kbSummary = kbSummary;
    }

    public String getKbContent()
    {
        return kbContent;
    }

    public void setKbContent(String kbContent)
    {
        this.kbContent = kbContent;
    }

    public String getKbCategory()
    {
        return kbCategory;
    }

    public void setKbCategory(String kbCategory)
    {
        this.kbCategory = kbCategory;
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
