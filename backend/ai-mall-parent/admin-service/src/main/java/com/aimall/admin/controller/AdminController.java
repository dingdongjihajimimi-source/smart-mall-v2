package com.aimall.admin.controller;

import com.aimall.admin.entity.Admin;
import com.aimall.admin.service.IAdminService;
import com.aimall.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 管理员控制器
 */
@Slf4j
@RestController
@RequestMapping("/admin")
@Tag(name = "Admin", description = "管理员接口")
@RequiredArgsConstructor
public class AdminController {

    private final IAdminService adminService;

    @Operation(summary = "管理员登录")
    @PostMapping("/login")
    public Result<Admin> login(@RequestBody Admin loginDto) {
        log.info("Admin login: {}", loginDto.getUsername());
        Admin admin = adminService.login(loginDto.getUsername(), loginDto.getPassword());
        if (admin != null) {
            return Result.success(admin);
        }
        return Result.error("用户名或密码错误");
    }

    @Operation(summary = "获取管理员信息")
    @GetMapping("/info/{id}")
    public Result<Admin> getInfo(@PathVariable Long id) {
        Admin admin = adminService.getById(id);
        return Result.success(admin);
    }

    @Operation(summary = "获取所有管理员")
    @GetMapping("/list")
    public Result<List<Admin>> list() {
        return Result.success(adminService.list());
    }

    @Operation(summary = "创建管理员")
    @PostMapping("/create")
    public Result<Boolean> create(@RequestBody Admin admin) {
        return Result.success(adminService.save(admin));
    }

    @Operation(summary = "更新管理员")
    @PostMapping("/update/{id}")
    public Result<Boolean> update(@PathVariable Long id, @RequestBody Admin admin) {
        admin.setId(id);
        return Result.success(adminService.updateById(admin));
    }

    @Operation(summary = "删除管理员")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@PathVariable Long id) {
        return Result.success(adminService.removeById(id));
    }

    @Operation(summary = "管理员退出登录")
    @PostMapping("/logout")
    public Result<?> logout() {
        return Result.success("退出成功");
    }
}
