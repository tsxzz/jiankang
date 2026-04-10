package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_diet_log")
public class HealthDietLog implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "log_id", type = IdType.AUTO)
    private Long logId;

    private Long profileId;

    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date logDate;

    private String mealType;

    private Long foodId;

    private String foodName;

    private BigDecimal amountG;

    private BigDecimal kcal;

    private BigDecimal proteinG;

    private BigDecimal fatG;

    private BigDecimal carbG;

    private String photoUrl;

    private String inputSource;

    private String note;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    @TableField(exist = false)
    private String profileNickName;

    @TableField(exist = false)
    private String profilePhonenumber;

    @TableField(exist = false)
    private String foodLibraryName;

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

    public Date getLogDate()
    {
        return logDate;
    }

    public void setLogDate(Date logDate)
    {
        this.logDate = logDate;
    }

    public String getMealType()
    {
        return mealType;
    }

    public void setMealType(String mealType)
    {
        this.mealType = mealType;
    }

    public Long getFoodId()
    {
        return foodId;
    }

    public void setFoodId(Long foodId)
    {
        this.foodId = foodId;
    }

    public String getFoodName()
    {
        return foodName;
    }

    public void setFoodName(String foodName)
    {
        this.foodName = foodName;
    }

    public BigDecimal getAmountG()
    {
        return amountG;
    }

    public void setAmountG(BigDecimal amountG)
    {
        this.amountG = amountG;
    }

    public BigDecimal getKcal()
    {
        return kcal;
    }

    public void setKcal(BigDecimal kcal)
    {
        this.kcal = kcal;
    }

    public BigDecimal getProteinG()
    {
        return proteinG;
    }

    public void setProteinG(BigDecimal proteinG)
    {
        this.proteinG = proteinG;
    }

    public BigDecimal getFatG()
    {
        return fatG;
    }

    public void setFatG(BigDecimal fatG)
    {
        this.fatG = fatG;
    }

    public BigDecimal getCarbG()
    {
        return carbG;
    }

    public void setCarbG(BigDecimal carbG)
    {
        this.carbG = carbG;
    }

    public String getPhotoUrl()
    {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl)
    {
        this.photoUrl = photoUrl;
    }

    public String getInputSource()
    {
        return inputSource;
    }

    public void setInputSource(String inputSource)
    {
        this.inputSource = inputSource;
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

    public String getFoodLibraryName()
    {
        return foodLibraryName;
    }

    public void setFoodLibraryName(String foodLibraryName)
    {
        this.foodLibraryName = foodLibraryName;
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
