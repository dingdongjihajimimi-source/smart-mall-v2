package com.aimall.common.utils;

import cn.hutool.core.util.StrUtil;

/**
 * 字符串工具类
 */
public class StringUtils extends StrUtil {
    
    /**
     * 判断字符串是否为空或空白
     */
    public static boolean isBlank(String str) {
        return StrUtil.isBlank(str);
    }
    
    /**
     * 判断字符串是否不为空或空白
     */
    public static boolean isNotBlank(String str) {
        return StrUtil.isNotBlank(str);
    }
}
