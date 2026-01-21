package com.aimall.ai.config;

import dev.langchain4j.model.chat.ChatLanguageModel;
import dev.langchain4j.model.openai.OpenAiChatModel;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.time.Duration;

/**
 * LangChain4j Configuration
 * 配置 AI 聊天模型（DeepSeek/OpenAI）
 */
@Slf4j
@Configuration
public class LangChain4jConfig {

    @Value("${langchain4j.api.base-url}")
    private String baseUrl;

    @Value("${langchain4j.api.key}")
    private String apiKey;

    @Value("${langchain4j.model.name}")
    private String modelName;

    @Value("${langchain4j.model.temperature:0.7}")
    private Double temperature;

    @Value("${langchain4j.model.timeout:60}")
    private Integer timeoutSeconds;

    @Value("${langchain4j.model.max-tokens:2000}")
    private Integer maxTokens;

    /**
     * 配置聊天语言模型
     */
    @Bean
    public ChatLanguageModel chatLanguageModel() {
        log.info("Initializing ChatLanguageModel");
        log.info("Base URL: {}", baseUrl);
        log.info("Model: {}", modelName);
        
        return OpenAiChatModel.builder()
                .baseUrl(baseUrl)
                .apiKey(apiKey)
                .modelName(modelName)
                .temperature(temperature)
                .maxTokens(maxTokens)
                .timeout(Duration.ofSeconds(timeoutSeconds))
                .logRequests(true)
                .logResponses(true)
                .build();
    }
}
