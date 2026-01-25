package com.aimall.customer.controller;

import com.aimall.common.result.Result;
import com.aimall.customer.entity.Product;
import com.aimall.customer.service.IProductService;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 商品控制器 - C端
 */
@Slf4j
@RestController
@RequestMapping("/product")
@Tag(name = "Product", description = "C端商品接口")
@RequiredArgsConstructor
public class ProductController {

    private final IProductService productService;

    @Operation(summary = "获取商品列表")
    @GetMapping("/list")
    public Result<IPage<Product>> getProductList(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size,
            @RequestParam(required = false) Long categoryId) {
        log.info("Getting product list - page: {}, size: {}, category: {}", page, size, categoryId);
        Page<Product> pageParam = new Page<>(page, size);
        IPage<Product> result;
        if (categoryId != null) {
            result = productService.getProductsByCategory(categoryId, pageParam);
        } else {
            result = productService.page(pageParam);
        }
        return Result.success(result);
    }

    @Operation(summary = "获取商品详情")
    @GetMapping("/{id}")
    public Result<Product> getProductDetail(@PathVariable Long id) {
        log.info("Getting product detail - id: {}", id);
        Product product = productService.getById(id);
        return Result.success(product);
    }

    @Operation(summary = "搜索商品")
    @GetMapping("/search")
    public Result<List<Product>> searchProducts(@RequestParam String keyword) {
        log.info("Searching products - keyword: {}", keyword);
        List<Product> products = productService.searchProducts(keyword);
        return Result.success(products);
    }

    @Operation(summary = "获取推荐商品")
    @GetMapping("/recommended")
    public Result<List<Product>> getRecommendedProducts(@RequestParam(defaultValue = "10") Integer limit) {
        log.info("Getting recommended products - limit: {}", limit);
        List<Product> products = productService.getRecommendedProducts(limit);
        return Result.success(products);
    }

    @Operation(summary = "获取热门商品")
    @GetMapping("/hot")
    public Result<List<Product>> getHotProducts(@RequestParam(defaultValue = "10") Integer limit) {
        log.info("Getting hot products - limit: {}", limit);
        List<Product> products = productService.getHotProducts(limit);
        return Result.success(products);
    }
}
