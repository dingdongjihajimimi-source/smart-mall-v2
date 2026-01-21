package com.aimall.ai.controller;

import com.aimall.ai.service.IntelligentService;
import com.aimall.common.result.Result;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

/**
 * AI智能服务控制器
 */
@Slf4j
@RestController
@RequestMapping("/intelligent")
@RequiredArgsConstructor
public class IntelligentController {

    private final IntelligentService intelligentService;

    /**
     * 生成商品描述
     */
    @PostMapping("/product-description")
    public Result<String> generateProductDescription(
            @RequestParam String productName,
            @RequestParam String category,
            @RequestParam(required = false) String features) {
        log.info("Request to generate product description");
        String description = intelligentService.generateProductDescription(
                productName, category, features != null ? features : "");
        return Result.success(description);
    }

    /**
     * 智能推荐
     */
    @PostMapping("/recommend")
    public Result<String> recommendProducts(
            @RequestParam String userPreferences,
            @RequestParam(required = false) String purchaseHistory) {
        log.info("Request to generate recommendations");
        String recommendations = intelligentService.recommendProducts(
                userPreferences, purchaseHistory != null ? purchaseHistory : "无");
        return Result.success(recommendations);
    }

    /**
     * 智能问答
     */
    @PostMapping("/qa")
    public Result<String> answerQuestion(
            @RequestParam String question,
            @RequestParam(required = false) String context) {
        log.info("Request to answer question");
        String answer = intelligentService.answerQuestion(question, context);
        return Result.success(answer);
    }

    /**
     * 标题优化
     */
    @PostMapping("/optimize-title")
    public Result<String> optimizeTitle(
            @RequestParam String currentTitle,
            @RequestParam String category) {
        log.info("Request to optimize product title");
        String optimizedTitles = intelligentService.optimizeProductTitle(currentTitle, category);
        return Result.success(optimizedTitles);
    }

    /**
     * 评论情感分析
     */
    @PostMapping("/sentiment-analysis")
    public Result<String> analyzeSentiment(@RequestParam String review) {
        log.info("Request to analyze review sentiment");
        String analysis = intelligentService.analyzeReviewSentiment(review);
        return Result.success(analysis);
    }
}
