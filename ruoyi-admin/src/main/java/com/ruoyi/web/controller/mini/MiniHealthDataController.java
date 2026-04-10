package com.ruoyi.web.controller.mini;

import java.math.BigDecimal;
import java.util.Date;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.system.domain.HealthData;
import com.ruoyi.system.service.IHealthDataService;

@Anonymous
@RestController
@RequestMapping("/mini/healthData")
public class MiniHealthDataController
{
    @Autowired
    private IHealthDataService healthDataService;

    @GetMapping("/list")
    public AjaxResult list(@RequestParam Long profileId, @RequestParam(value = "limit", required = false) Integer limit)
    {
        if (!healthDataService.profileExists(profileId))
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(healthDataService.selectMiniList(profileId, limit));
    }

    @GetMapping("/detail/{dataId}")
    public AjaxResult detail(@PathVariable Long dataId, @RequestParam Long profileId)
    {
        HealthData row = healthDataService.selectMiniOne(dataId, profileId);
        if (row == null)
        {
            return AjaxResult.error("记录不存在");
        }
        return AjaxResult.success(row);
    }

    @PostMapping
    public AjaxResult add(@RequestBody MiniHealthDataBody body)
    {
        AjaxResult err = validateBody(body, false);
        if (err != null)
        {
            return err;
        }
        if (!healthDataService.profileExists(body.getProfileId()))
        {
            return AjaxResult.error("档案不存在，请先在「我的」完成个人信息");
        }
        Date recordDate = DateUtils.parseDate(body.getRecordDate());
        if (recordDate == null)
        {
            return AjaxResult.error("测量日期格式不正确，请使用 yyyy-MM-dd");
        }
        if (!hasMeasure(body))
        {
            return AjaxResult.error("请至少填写体重或血压");
        }
        HealthData row = new HealthData();
        row.setProfileId(body.getProfileId());
        row.setRecordDate(recordDate);
        row.setWeight(body.getWeight());
        row.setBpHigh(body.getBpHigh());
        row.setBpLow(body.getBpLow());
        row.setRemark(body.getRemark());
        row.setCreateBy("mini");
        row.setUpdateBy("mini");
        return healthDataService.insertRow(row) > 0 ? AjaxResult.success(row) : AjaxResult.error("新增失败");
    }

    @PutMapping
    public AjaxResult edit(@RequestBody MiniHealthDataBody body)
    {
        if (body.getDataId() == null)
        {
            return AjaxResult.error("记录ID不能为空");
        }
        AjaxResult err = validateBody(body, true);
        if (err != null)
        {
            return err;
        }
        HealthData exists = healthDataService.selectMiniOne(body.getDataId(), body.getProfileId());
        if (exists == null)
        {
            return AjaxResult.error("记录不存在");
        }
        Date recordDate = DateUtils.parseDate(body.getRecordDate());
        if (recordDate == null)
        {
            return AjaxResult.error("测量日期格式不正确");
        }
        if (!hasMeasure(body))
        {
            return AjaxResult.error("请至少填写体重或血压");
        }
        return toAjax(healthDataService.updateMiniMeasure(
            body.getDataId(), body.getProfileId(), recordDate,
            body.getWeight(), body.getBpHigh(), body.getBpLow(), body.getRemark()));
    }

    @DeleteMapping("/{dataId}")
    public AjaxResult remove(@PathVariable Long dataId, @RequestParam Long profileId)
    {
        int n = healthDataService.deleteMini(dataId, profileId);
        return n > 0 ? AjaxResult.success() : AjaxResult.error("删除失败或记录不存在");
    }

    private static boolean hasMeasure(MiniHealthDataBody body)
    {
        if (body.getWeight() != null && body.getWeight().compareTo(BigDecimal.ZERO) > 0)
        {
            return true;
        }
        if (body.getBpHigh() != null && body.getBpHigh() > 0 && body.getBpLow() != null && body.getBpLow() > 0)
        {
            return true;
        }
        return false;
    }

    private static AjaxResult validateBody(MiniHealthDataBody body, boolean isUpdate)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("档案ID不能为空");
        }
        if (body.getRecordDate() == null || body.getRecordDate().isEmpty())
        {
            return AjaxResult.error("测量日期不能为空");
        }
        return null;
    }

    private AjaxResult toAjax(int rows)
    {
        return rows > 0 ? AjaxResult.success() : AjaxResult.error();
    }

    public static class MiniHealthDataBody
    {
        private Long dataId;
        private Long profileId;
        private String recordDate;
        private BigDecimal weight;
        private Integer bpHigh;
        private Integer bpLow;
        private String remark;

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

        public String getRecordDate()
        {
            return recordDate;
        }

        public void setRecordDate(String recordDate)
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
    }
}
