package com.ruoyi.web.controller.mini;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.HealthUserProfile;
import com.ruoyi.system.service.IHealthUserProfileService;
import com.ruoyi.system.service.ISysUserService;

/**
 * 小程序用户档案（匿名，通过本地 profileId 关联）
 */
@Anonymous
@RestController
@RequestMapping("/mini/profile")
public class MiniProfileController
{
    @Autowired
    private IHealthUserProfileService healthUserProfileService;

    @Autowired
    private ISysUserService sysUserService;

    /** 首次进入个人中心时创建档案 */
    @PostMapping("/init")
    public AjaxResult init()
    {
        HealthUserProfile row = healthUserProfileService.createMiniProfile();
        if (row == null)
        {
            return AjaxResult.error("创建档案失败");
        }
        return AjaxResult.success(row);
    }

    @GetMapping("/{profileId}")
    public AjaxResult get(@PathVariable Long profileId)
    {
        HealthUserProfile row = healthUserProfileService.selectById(profileId);
        if (row == null)
        {
            return AjaxResult.error("档案不存在");
        }
        return AjaxResult.success(row);
    }

    @PutMapping
    public AjaxResult update(@RequestBody MiniProfileUpdateBody body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("profileId 不能为空");
        }
        HealthUserProfile exists = healthUserProfileService.selectById(body.getProfileId());
        if (exists == null)
        {
            return AjaxResult.error("档案不存在");
        }
        int n = healthUserProfileService.updateMiniFields(
            body.getProfileId(),
            body.getNickName(),
            body.getAge(),
            body.getSex(),
            body.getPhonenumber());
        return n > 0 ? AjaxResult.success() : AjaxResult.error("保存失败");
    }

    /**
     * 仅当后台为该档案填写了 userId（绑定若依账号）时可修改密码
     */
    @PutMapping("/password")
    public AjaxResult password(@RequestBody MiniPwdBody body)
    {
        if (body.getProfileId() == null)
        {
            return AjaxResult.error("profileId 不能为空");
        }
        if (StringUtils.isEmpty(body.getOldPassword()) || StringUtils.isEmpty(body.getNewPassword()))
        {
            return AjaxResult.error("密码不能为空");
        }
        HealthUserProfile profile = healthUserProfileService.selectById(body.getProfileId());
        if (profile == null)
        {
            return AjaxResult.error("档案不存在");
        }
        if (profile.getUserId() == null)
        {
            return AjaxResult.error("未绑定系统账号，无法在此处修改密码，请联系管理员绑定");
        }
        SysUser user = sysUserService.selectUserById(profile.getUserId());
        if (user == null)
        {
            return AjaxResult.error("绑定的系统用户不存在");
        }
        String enc = user.getPassword();
        if (!SecurityUtils.matchesPassword(body.getOldPassword(), enc))
        {
            return AjaxResult.error("原密码错误");
        }
        if (SecurityUtils.matchesPassword(body.getNewPassword(), enc))
        {
            return AjaxResult.error("新密码不能与旧密码相同");
        }
        String newEnc = SecurityUtils.encryptPassword(body.getNewPassword());
        return toAjax(sysUserService.resetUserPwd(profile.getUserId(), newEnc));
    }

    private AjaxResult toAjax(int rows)
    {
        return rows > 0 ? AjaxResult.success() : AjaxResult.error();
    }

    public static class MiniProfileUpdateBody
    {
        private Long profileId;
        private String nickName;
        private Integer age;
        private String sex;
        private String phonenumber;

        public Long getProfileId()
        {
            return profileId;
        }

        public void setProfileId(Long profileId)
        {
            this.profileId = profileId;
        }

        public String getNickName()
        {
            return nickName;
        }

        public void setNickName(String nickName)
        {
            this.nickName = nickName;
        }

        public Integer getAge()
        {
            return age;
        }

        public void setAge(Integer age)
        {
            this.age = age;
        }

        public String getSex()
        {
            return sex;
        }

        public void setSex(String sex)
        {
            this.sex = sex;
        }

        public String getPhonenumber()
        {
            return phonenumber;
        }

        public void setPhonenumber(String phonenumber)
        {
            this.phonenumber = phonenumber;
        }
    }

    public static class MiniPwdBody
    {
        private Long profileId;
        private String oldPassword;
        private String newPassword;

        public Long getProfileId()
        {
            return profileId;
        }

        public void setProfileId(Long profileId)
        {
            this.profileId = profileId;
        }

        public String getOldPassword()
        {
            return oldPassword;
        }

        public void setOldPassword(String oldPassword)
        {
            this.oldPassword = oldPassword;
        }

        public String getNewPassword()
        {
            return newPassword;
        }

        public void setNewPassword(String newPassword)
        {
            this.newPassword = newPassword;
        }
    }
}
