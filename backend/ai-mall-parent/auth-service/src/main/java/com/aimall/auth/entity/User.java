package com.aimall.auth.entity;

import com.aimall.common.enums.MembershipTier;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 用户实体类
 */
@Data
@TableName("user")
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 用户名
     */
    private String username;

    /**
     * 密码
     */
    private String password;

    /**
     * 昵称
     */
    private String nickname;

    /**
     * 手机号码
     */
    private String phone;

    /**
     * 帐号启用状态:0->禁用；1->启用
     */
    private Integer status;

    /**
     * 注册时间
     */
    private LocalDateTime createTime;

    /**
     * 头像
     */
    private String icon;

    /**
     * 性别：0->未知；1->男；2->女
     */
    private Integer gender;

    /**
     * 生日
     */
    private LocalDate birthday;

    /**
     * 所做城市
     */
    private String city;

    /**
     * 职业
     */
    private String job;

    /**
     * 个性签名
     */
    private String personalizedSignature;

    /**
     * 用户来源
     */
    private Integer sourceType;

    /**
     * 积分
     */
    private Integer integration;

    /**
     * 成长值
     */
    private Integer growth;

    /**
     * 会员等级
     */
    private String membershipTier;

    /**
     * 剩余抽奖次数
     */
    private Integer luckeyCount;

    /**
     * 历史积分数量
     */
    private Integer historyIntegration;

    /**
     * 根据成长值计算并更新会员等级
     */
    public void calculateAndUpdateTier() {
        if (this.growth == null) {
            this.growth = 0;
        }
        MembershipTier tier = MembershipTier.fromGrowth(this.growth);
        this.membershipTier = tier.getCode();
    }

    /**
     * 获取会员等级枚举
     */
    public MembershipTier getMembershipTierEnum() {
        return MembershipTier.fromCode(this.membershipTier);
    }

    /**
     * 邀请码 (非数据库字段)
     */
    @com.baomidou.mybatisplus.annotation.TableField(exist = false)
    private String invitationCode;
}
