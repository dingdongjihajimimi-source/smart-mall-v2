package com.aimall.customer.entity;

import com.aimall.common.entity.BaseEntity;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;

/**
 * 商品实体
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName(value = "product", autoResultMap = true)
public class Product extends BaseEntity {
    
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 商品名称
     */
    private String name;
    
    /**
     * 商品分类
     */
    private String category;
    
    /**
     * 商品描述
     */
    private String description;
    
    /**
     * 商品价格
     */
    private BigDecimal price;

    /**
     * 原价
     */
    private BigDecimal originalPrice;
    
    /**
     * 库存数量
     */
    private Integer stock;

    /**
     * 销量
     */
    private Integer sales;
    
    /**
     * 商品主图URL
     */
    private String imageUrl;

    /**
     * 商品图片列表
     */
    private String images;

    /**
     * 商品标签
     */
    private String tags;
    
    /**
     * 商品状态 1:上架 0:下架
     */
    private Integer status;

    /**
     * 是否热门
     */
    private Integer isHot;

    /**
     * 是否新品
     */
    /**
     * 是否新品
     */
    private Integer isNew;

    /**
     * Product Category ID
     */
    private Long productCategoryId;

    /**
     * Product Category Name
     */
    private String productCategoryName;
}
