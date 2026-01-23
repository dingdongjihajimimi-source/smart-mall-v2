package com.aimall.customer.mapper;

import com.aimall.customer.entity.Product;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * Product Mapper Interface
 */
@Mapper
public interface ProductMapper extends BaseMapper<Product> {
}
