package com.aimall.auth.controller;

import com.aimall.auth.entity.User;
import com.aimall.auth.service.IUserService;
import com.aimall.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * 认证控制器
 */
@Slf4j
@RestController
@RequestMapping("/auth")
@Tag(name = "Auth", description = "认证服务接口")
@RequiredArgsConstructor
public class AuthController {

    private final IUserService userService;

    @Operation(summary = "用户登录")
    @PostMapping("/login")
    public Result<String> login(@RequestBody Map<String, String> loginMap) {
        String username = loginMap.get("username");
        String password = loginMap.get("password");
        log.info("User login: {}", username);
        String token = userService.login(username, password);
        return Result.success(token);
    }

    @Operation(summary = "用户注册")
    @PostMapping("/register")
    public Result<User> register(@RequestBody User user) {
        log.info("User register: {}", user.getUsername());
        User registeredUser = userService.register(user);
        return Result.success(registeredUser);
    }
    
    @Operation(summary = "获取用户信息")
    @GetMapping("/info")
    public Result<?> getUserInfo() {
        // TODO: Implement get user info logic from SecurityContext
        return Result.success("用户信息");
    }
}
