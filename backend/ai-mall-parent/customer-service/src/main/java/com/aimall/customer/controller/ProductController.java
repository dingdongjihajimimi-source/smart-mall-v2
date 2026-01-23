package com.aimall.customer.controller;

import com.aimall.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * 商品控制器 - C端
 */
@Slf4j
@RestController
@RequestMapping("/product")
@Tag(name = "Product", description = "C端商品接口")
@RequiredArgsConstructor
public class ProductController {
    
    /**
     * 获取商品列表
     */
    @Operation(summary = "获取商品列表")
    @GetMapping("/list")
    public Result<?> getProductList(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size,
            @RequestParam(required = false) String category) {
        log.info("Getting product list - page: {}, size: {}, category: {}", page, size, category);
        // TODO: 实现商品列表查询
        return Result.success("商品列表查询成功");
    }
    
    /**
     * 获取商品详情
     */
    @Operation(summary = "获取商品详情")
    @GetMapping("/{id}")
    public Result<?> getProductDetail(@PathVariable Long id) {
        log.info("Getting product detail - id: {}", id);
        // TODO: 实现商品详情查询
        return Result.success("商品详情查询成功");
    }
    
    /**
     * 搜索商品
     */
    @Operation(summary = "搜索商品")
    @GetMapping("/search")
    public Result<?> searchProducts(@RequestParam String keyword) {
        log.info("Searching products - keyword: {}", keyword);
        // TODO: 实现商品搜索
        return Result.success("商品搜索成功");
    }
}
