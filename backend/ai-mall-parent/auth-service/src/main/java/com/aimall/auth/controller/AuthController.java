package com.aimall.auth.controller;

import com.aimall.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

/**
 * 认证控制器
 */
@Slf4j
@RestController
@RequestMapping("/auth")
@Tag(name = "Auth", description = "认证服务接口")
@RequiredArgsConstructor
public class AuthController {

    @Operation(summary = "用户登录")
    @PostMapping("/login")
    public Result<?> login(@RequestBody Object loginDto) {
        log.info("User login: {}", loginDto);
        // TODO: Implement login logic
        return Result.success("登录成功");
    }

    @Operation(summary = "用户注册")
    @PostMapping("/register")
    public Result<?> register(@RequestBody Object registerDto) {
        log.info("User register: {}", registerDto);
        // TODO: Implement register logic
        return Result.success("注册成功");
    }
    
    @Operation(summary = "获取用户信息")
    @GetMapping("/info")
    public Result<?> getUserInfo() {
        // TODO: Implement get user info logic
        return Result.success("用户信息");
    }
}
