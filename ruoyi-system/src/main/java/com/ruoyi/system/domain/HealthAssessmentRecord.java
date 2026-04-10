package com.ruoyi.system.domain;

import java.io.Serializable;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_assessment_record")
public class HealthAssessmentRecord implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "record_id", type = IdType.AUTO)
    private Long recordId;

    private Long profileId;

    private Long methodId;

    private String methodName;

    private String summary;

    private String detail;

    /** ok | warn | risk */
    private String resultLevel;

    private String rawInputJson;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    @TableField(exist = false)
    private String profileNickName;

    @TableField(exist = false)
    private String profilePhonenumber;

    @TableField(exist = false)
    private String beginCreateTime;

    @TableField(exist = false)
    private String endCreateTime;

    public Long getRecordId()
    {
        return recordId;
    }

    public void setRecordId(Long recordId)
    {
        this.recordId = recordId;
    }

    public Long getProfileId()
    {
        return profileId;
    }

    public void setProfileId(Long profileId)
    {
        this.profileId = profileId;
    }

    public Long getMethodId()
    {
        return methodId;
    }

    public void setMethodId(Long methodId)
    {
        this.methodId = methodId;
    }

    public String getMethodName()
    {
        return methodName;
    }

    public void setMethodName(String methodName)
    {
        this.methodName = methodName;
    }

    public String getSummary()
    {
        return summary;
    }

    public void setSummary(String summary)
    {
        this.summary = summary;
    }

    public String getDetail()
    {
        return detail;
    }

    public void setDetail(String detail)
    {
        this.detail = detail;
    }

    public String getResultLevel()
    {
        return resultLevel;
    }

    public void setResultLevel(String resultLevel)
    {
        this.resultLevel = resultLevel;
    }

    public String getRawInputJson()
    {
        return rawInputJson;
    }

    public void setRawInputJson(String rawInputJson)
    {
        this.rawInputJson = rawInputJson;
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

    public String getBeginCreateTime()
    {
        return beginCreateTime;
    }

    public void setBeginCreateTime(String beginCreateTime)
    {
        this.beginCreateTime = beginCreateTime;
    }

    public String getEndCreateTime()
    {
        return endCreateTime;
    }

    public void setEndCreateTime(String endCreateTime)
    {
        this.endCreateTime = endCreateTime;
    }
}
