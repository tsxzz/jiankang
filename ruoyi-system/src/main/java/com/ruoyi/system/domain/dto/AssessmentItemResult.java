package com.ruoyi.system.domain.dto;

import java.io.Serializable;

/**
 * 单次评估结果（返回小程序 / 落库前）
 */
public class AssessmentItemResult implements Serializable
{
    private static final long serialVersionUID = 1L;

    private Long methodId;
    private String methodName;
    private String methodCode;
    private String assessmentType;
    private String summary;
    private String detail;
    /** ok / warn / risk */
    private String resultLevel;
    private Long recordId;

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

    public String getMethodCode()
    {
        return methodCode;
    }

    public void setMethodCode(String methodCode)
    {
        this.methodCode = methodCode;
    }

    public String getAssessmentType()
    {
        return assessmentType;
    }

    public void setAssessmentType(String assessmentType)
    {
        this.assessmentType = assessmentType;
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

    public Long getRecordId()
    {
        return recordId;
    }

    public void setRecordId(Long recordId)
    {
        this.recordId = recordId;
    }
}
