package com.ruoyi.web.controller.health;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.HealthConsultRecord;
import com.ruoyi.system.service.IHealthConsultRecordService;

@RestController
@RequestMapping("/health/consultRecord")
public class HealthConsultRecordController extends BaseController
{
    @Autowired
    private IHealthConsultRecordService healthConsultRecordService;

    @PreAuthorize("@ss.hasPermi('health:consultRec:list')")
    @GetMapping("/list")
    public TableDataInfo list(HealthConsultRecord query)
    {
        startPage();
        return getDataTable(healthConsultRecordService.selectAdminList(query));
    }

    @PreAuthorize("@ss.hasPermi('health:consultRec:query')")
    @GetMapping("/{recordId}")
    public AjaxResult getInfo(@PathVariable Long recordId)
    {
        return success(healthConsultRecordService.selectById(recordId));
    }

    @PreAuthorize("@ss.hasPermi('health:consultRec:reply')")
    @Log(title = "用户咨询回复", businessType = BusinessType.UPDATE)
    @PutMapping("/reply")
    public AjaxResult reply(@RequestBody HealthConsultRecord body)
    {
        if (body.getRecordId() == null)
        {
            return error("记录ID不能为空");
        }
        if (body.getAnswerContent() == null || body.getAnswerContent().trim().isEmpty())
        {
            return error("回复内容不能为空");
        }
        int n = healthConsultRecordService.replyRecord(body.getRecordId(), body.getAnswerContent(), getUsername());
        return n > 0 ? success() : error("回复失败，记录可能不存在");
    }

    @PreAuthorize("@ss.hasPermi('health:consultRec:remove')")
    @Log(title = "用户咨询记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(healthConsultRecordService.deleteByIds(recordIds));
    }
}
