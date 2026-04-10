package com.ruoyi.web.controller.mini;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.config.RuoYiConfig;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.file.FileUploadUtils;
import com.ruoyi.framework.config.ServerConfig;
import com.ruoyi.system.domain.HealthConsultKnowledge;
import com.ruoyi.system.domain.HealthConsultRecord;
import com.ruoyi.system.service.IHealthConsultKnowledgeService;
import com.ruoyi.system.service.IHealthConsultRecordService;

@Anonymous
@RestController
@RequestMapping("/mini/consult")
public class MiniConsultController
{
    @Autowired
    private IHealthConsultKnowledgeService healthConsultKnowledgeService;

    @Autowired
    private IHealthConsultRecordService healthConsultRecordService;

    @Autowired
    private ServerConfig serverConfig;

    @PostMapping("/upload")
    public AjaxResult upload(@RequestParam("file") MultipartFile file) throws Exception
    {
        if (file == null || file.isEmpty())
        {
            return AjaxResult.error("请选择图片文件");
        }
        String filePath = RuoYiConfig.getUploadPath();
        String fileName = FileUploadUtils.upload(filePath, file);
        String url = serverConfig.getUrl() + fileName;
        AjaxResult ajax = AjaxResult.success();
        ajax.put("url", url);
        ajax.put("fileName", fileName);
        return ajax;
    }

    @GetMapping("/knowledge/list")
    public AjaxResult knowledgeList(
        @RequestParam(value = "kbCategory", required = false) String kbCategory,
        @RequestParam(value = "keyword", required = false) String keyword,
        @RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthConsultKnowledgeService.selectMiniList(kbCategory, keyword, limit));
    }

    @GetMapping("/knowledge/detail/{kbId}")
    public AjaxResult knowledgeDetail(@PathVariable Long kbId)
    {
        HealthConsultKnowledge k = healthConsultKnowledgeService.selectMiniDetail(kbId);
        if (k == null)
        {
            return AjaxResult.error("文章不存在或已下架");
        }
        return AjaxResult.success(k);
    }

    @GetMapping("/record/list")
    public AjaxResult recordList(@RequestParam Long profileId, @RequestParam(value = "limit", required = false) Integer limit)
    {
        return AjaxResult.success(healthConsultRecordService.selectMiniList(profileId, limit));
    }

    @GetMapping("/record/detail/{recordId}")
    public AjaxResult recordDetail(@PathVariable Long recordId, @RequestParam Long profileId)
    {
        HealthConsultRecord r = healthConsultRecordService.selectMiniOne(recordId, profileId);
        if (r == null)
        {
            return AjaxResult.error("记录不存在");
        }
        return AjaxResult.success(r);
    }

    @PostMapping("/record")
    public AjaxResult submitRecord(@RequestBody MiniConsultRecordBody body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("请先完善个人信息档案");
        }
        if (!StringUtils.hasText(body.getQuestionTitle()))
        {
            return AjaxResult.error("请填写问题标题");
        }
        if (!StringUtils.hasText(body.getQuestionContent()))
        {
            return AjaxResult.error("请填写问题详情");
        }
        HealthConsultRecord row = new HealthConsultRecord();
        row.setProfileId(body.getProfileId());
        row.setQuestionTitle(body.getQuestionTitle().trim());
        row.setQuestionContent(body.getQuestionContent().trim());
        row.setImageUrl(StringUtils.hasText(body.getImageUrl()) ? body.getImageUrl().trim() : null);
        int n = healthConsultRecordService.insertFromMini(row);
        if (n <= 0)
        {
            return AjaxResult.error("提交失败，请确认已在「我的」中创建档案");
        }
        return AjaxResult.success(row);
    }

    public static class MiniConsultRecordBody
    {
        private Long profileId;

        private String questionTitle;

        private String questionContent;

        private String imageUrl;

        public Long getProfileId()
        {
            return profileId;
        }

        public void setProfileId(Long profileId)
        {
            this.profileId = profileId;
        }

        public String getQuestionTitle()
        {
            return questionTitle;
        }

        public void setQuestionTitle(String questionTitle)
        {
            this.questionTitle = questionTitle;
        }

        public String getQuestionContent()
        {
            return questionContent;
        }

        public void setQuestionContent(String questionContent)
        {
            this.questionContent = questionContent;
        }

        public String getImageUrl()
        {
            return imageUrl;
        }

        public void setImageUrl(String imageUrl)
        {
            this.imageUrl = imageUrl;
        }
    }
}
