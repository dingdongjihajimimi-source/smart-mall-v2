package com.aimall.common.enums;

import lombok.Getter;

/**
 * 会员等级枚举
 */
@Getter
public enum MembershipTier {
    
    BRONZE_MEMBER("BRONZE_MEMBER", "青铜会员", 0, 999),
    GOLD_MEMBER("GOLD_MEMBER", "黄金会员", 1000, 4999),
    DIAMOND_MEMBER("DIAMOND_MEMBER", "钻石会员", 5000, Integer.MAX_VALUE);
    
    private final String code;
    private final String description;
    private final int minGrowth;
    private final int maxGrowth;
    
    MembershipTier(String code, String description, int minGrowth, int maxGrowth) {
        this.code = code;
        this.description = description;
        this.minGrowth = minGrowth;
        this.maxGrowth = maxGrowth;
    }
    
    /**
     * 根据成长值计算会员等级
     */
    public static MembershipTier fromGrowth(int growth) {
        if (growth >= DIAMOND_MEMBER.minGrowth) {
            return DIAMOND_MEMBER;
        } else if (growth >= GOLD_MEMBER.minGrowth) {
            return GOLD_MEMBER;
        } else {
            return BRONZE_MEMBER;
        }
    }
    
    /**
     * 从字符串转换
     */
    public static MembershipTier fromCode(String code) {
        for (MembershipTier tier : values()) {
            if (tier.code.equals(code)) {
                return tier;
            }
        }
        return BRONZE_MEMBER; // 默认青铜会员
    }
}
