package com.aimall.admin.controller;

import com.aimall.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

/**
 * 管理员控制器
 */
@Slf4j
@RestController
@RequestMapping("/admin")
@Tag(name = "Admin", description = "管理员接口")
@RequiredArgsConstructor
public class AdminController {

    @Operation(summary = "管理员登录")
    @PostMapping("/login")
    public Result<?> login(@RequestBody Object loginDto) {
        log.info("Admin login: {}", loginDto);
        // TODO: Implement admin login logic
        return Result.success("登录成功");
    }

    @Operation(summary = "获取管理员信息")
    @GetMapping("/info")
    public Result<?> getInfo() {
        // TODO: Implement get admin info logic
        return Result.success("管理员信息");
    }
    
    @Operation(summary = "管理员退出登录")
    @PostMapping("/logout")
    public Result<?> logout() {
        return Result.success("退出成功");
    }
}
