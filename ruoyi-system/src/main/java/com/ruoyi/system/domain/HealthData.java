package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 小程序健康数据 health_data
 */
@TableName("health_data")
public class HealthData implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "data_id", type = IdType.AUTO)
    private Long dataId;

    private Long profileId;

    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date recordDate;

    private BigDecimal weight;

    private Integer bpHigh;

    private Integer bpLow;

    private String remark;

    private String createBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    private String updateBy;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    @TableField(exist = false)
    private String beginRecordDate;

    @TableField(exist = false)
    private String endRecordDate;

    /** 查询：按小程序用户昵称模糊；列表返回：该条记录所属用户昵称 */
    @TableField(exist = false)
    private String profileNickName;

    /** 查询：按手机号模糊；列表返回：该条记录所属用户手机号 */
    @TableField(exist = false)
    private String profilePhonenumber;

    public Long getDataId()
    {
        return dataId;
    }

    public void setDataId(Long dataId)
    {
        this.dataId = dataId;
    }

    public Long getProfileId()
    {
        return profileId;
    }

    public void setProfileId(Long profileId)
    {
        this.profileId = profileId;
    }

    public Date getRecordDate()
    {
        return recordDate;
    }

    public void setRecordDate(Date recordDate)
    {
        this.recordDate = recordDate;
    }

    public BigDecimal getWeight()
    {
        return weight;
    }

    public void setWeight(BigDecimal weight)
    {
        this.weight = weight;
    }

    public Integer getBpHigh()
    {
        return bpHigh;
    }

    public void setBpHigh(Integer bpHigh)
    {
        this.bpHigh = bpHigh;
    }

    public Integer getBpLow()
    {
        return bpLow;
    }

    public void setBpLow(Integer bpLow)
    {
        this.bpLow = bpLow;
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

    public String getBeginRecordDate()
    {
        return beginRecordDate;
    }

    public void setBeginRecordDate(String beginRecordDate)
    {
        this.beginRecordDate = beginRecordDate;
    }

    public String getEndRecordDate()
    {
        return endRecordDate;
    }

    public void setEndRecordDate(String endRecordDate)
    {
        this.endRecordDate = endRecordDate;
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
