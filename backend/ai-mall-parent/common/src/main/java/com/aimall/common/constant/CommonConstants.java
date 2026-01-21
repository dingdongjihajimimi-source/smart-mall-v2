package com.aimall.common.constant;

/**
 * 公共常量
 */
public class CommonConstants {
    
    /**
     * 状态码
     */
    public static final class StatusCode {
        public static final Integer SUCCESS = 200;
        public static final Integer BAD_REQUEST = 400;
        public static final Integer UNAUTHORIZED = 401;
        public static final Integer FORBIDDEN = 403;
        public static final Integer NOT_FOUND = 404;
        public static final Integer INTERNAL_ERROR = 500;
    }
    
    /**
     * 用户状态
     */
    public static final class UserStatus {
        public static final Integer ENABLED = 1;
        public static final Integer DISABLED = 0;
    }
    
    /**
     * 删除标记
     */
    public static final class DeleteFlag {
        public static final Integer NOT_DELETED = 0;
        public static final Integer DELETED = 1;
    }
    
    /**
     * 商品状态
     */
    public static final class ProductStatus {
        public static final Integer ON_SALE = 1;
        public static final Integer OFF_SALE = 0;
    }
    
    /**
     * 订单状态
     */
    public static final class OrderStatus {
        public static final Integer PENDING_PAYMENT = 1;
        public static final Integer PAID = 2;
        public static final Integer SHIPPED = 3;
        public static final Integer COMPLETED = 4;
        public static final Integer CANCELLED = 5;
    }
}
