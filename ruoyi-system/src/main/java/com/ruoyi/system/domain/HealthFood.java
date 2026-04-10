package com.ruoyi.system.domain;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;

@TableName("health_food")
public class HealthFood implements Serializable
{
    private static final long serialVersionUID = 1L;

    @TableId(value = "food_id", type = IdType.AUTO)
    private Long foodId;

    private String foodName;

    private String category;

    private String iconTag;

    /** MP 默认驼峰会把 Per100g 转成 per100g，与库表 kcal_per_100g 不一致，须显式指定 */
    @TableField("kcal_per_100g")
    private BigDecimal kcalPer100g;

    @TableField("protein_per_100g")
    private BigDecimal proteinPer100g;

    @TableField("fat_per_100g")
    private BigDecimal fatPer100g;

    @TableField("carb_per_100g")
    private BigDecimal carbPer100g;

    @TableField("default_portion_g")
    private Integer defaultPortionG;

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

    public BigDecimal getKcalPer100g()
    {
        return kcalPer100g;
    }

    public void setKcalPer100g(BigDecimal kcalPer100g)
    {
        this.kcalPer100g = kcalPer100g;
    }

    public BigDecimal getProteinPer100g()
    {
        return proteinPer100g;
    }

    public void setProteinPer100g(BigDecimal proteinPer100g)
    {
        this.proteinPer100g = proteinPer100g;
    }

    public BigDecimal getFatPer100g()
    {
        return fatPer100g;
    }

    public void setFatPer100g(BigDecimal fatPer100g)
    {
        this.fatPer100g = fatPer100g;
    }

    public BigDecimal getCarbPer100g()
    {
        return carbPer100g;
    }

    public void setCarbPer100g(BigDecimal carbPer100g)
    {
        this.carbPer100g = carbPer100g;
    }

    public Integer getDefaultPortionG()
    {
        return defaultPortionG;
    }

    public void setDefaultPortionG(Integer defaultPortionG)
    {
        this.defaultPortionG = defaultPortionG;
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
