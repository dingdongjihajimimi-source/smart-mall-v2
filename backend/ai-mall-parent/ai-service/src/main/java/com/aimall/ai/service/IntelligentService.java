package com.aimall.ai.service;

import dev.langchain4j.model.chat.ChatLanguageModel;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * AI智能服务
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class IntelligentService {

    private final ChatLanguageModel chatLanguageModel;

    /**
     * 生成商品描述
     */
    public String generateProductDescription(String productName, String category, String features) {
        String prompt = String.format(
            "请为以下商品生成一段吸引人的商品描述（100-150字）：\n" +
            "商品名称：%s\n" +
            "商品分类：%s\n" +
            "商品特点：%s\n" +
            "要求：突出商品特点，语言生动，适合电商平台展示。",
            productName, category, features
        );
        
        try {
            log.info("Generating product description for: {}", productName);
            String response = chatLanguageModel.generate(prompt);
            log.info("Generated description successfully");
            return response;
        } catch (Exception e) {
            log.error("Failed to generate product description", e);
            return "商品描述生成失败";
        }
    }

    /**
     * 智能推荐商品
     */
    public String recommendProducts(String userPreferences, String purchaseHistory) {
        String prompt = String.format(
            "基于用户的偏好和购买历史，推荐3-5个适合的商品类别：\n" +
            "用户偏好：%s\n" +
            "购买历史：%s\n" +
            "请以列表形式给出推荐，并简要说明推荐理由。",
            userPreferences, purchaseHistory
        );
        
        try {
            log.info("Generating recommendations for user");
            return chatLanguageModel.generate(prompt);
        } catch (Exception e) {
            log.error("Failed to generate recommendations", e);
            return "推荐生成失败";
        }
    }

    /**
     * 智能客服问答
     */
    public String answerQuestion(String question, String context) {
        String prompt = String.format(
            "作为专业的电商客服，请回答以下问题：\n" +
            "问题：%s\n" +
            "相关信息：%s\n" +
            "要求：简洁准确，态度友好。",
            question, context != null ? context : "无"
        );
        
        try {
            log.info("Answering customer question");
            return chatLanguageModel.generate(prompt);
        } catch (Exception e) {
            log.error("Failed to answer question", e);
            return "抱歉，暂时无法回答您的问题";
        }
    }

    /**
     * 生成商品标题优化建议
     */
    public String optimizeProductTitle(String currentTitle, String category) {
        String prompt = String.format(
            "请优化以下商品标题，使其更具吸引力和搜索友好性：\n" +
            "当前标题：%s\n" +
            "商品分类：%s\n" +
            "要求：突出卖点，包含关键词，控制在30字以内。给出3个优化方案。",
            currentTitle, category
        );
        
        try {
            log.info("Optimizing product title");
            return chatLanguageModel.generate(prompt);
        } catch (Exception e) {
            log.error("Failed to optimize title", e);
            return "标题优化失败";
        }
    }

    /**
     * 分析用户评论情感
     */
    public String analyzeReviewSentiment(String review) {
        String prompt = String.format(
            "请分析以下用户评论的情感倾向，并给出改进建议：\n" +
            "评论内容：%s\n" +
            "请评估：1) 情感倾向（正面/中性/负面）2) 关键问题点 3) 改进建议",
            review
        );
        
        try {
            log.info("Analyzing review sentiment");
            return chatLanguageModel.generate(prompt);
        } catch (Exception e) {
            log.error("Failed to analyze sentiment", e);
            return "情感分析失败";
        }
    }
}
