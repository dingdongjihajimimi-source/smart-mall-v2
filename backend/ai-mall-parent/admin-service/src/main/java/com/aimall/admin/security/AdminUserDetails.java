package com.aimall.admin.security;

import com.aimall.admin.entity.Admin;
import lombok.Getter;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.Collections;

/**
 * 管理员UserDetails实现
 */
@Getter
public class AdminUserDetails implements UserDetails {
    
    private final Admin admin;
    private final Collection<? extends GrantedAuthority> authorities;
    
    public AdminUserDetails(Admin admin) {
        this.admin = admin;
        
        // 管理员固定为ADMIN角色
        this.authorities = Collections.singletonList(
            new SimpleGrantedAuthority("ROLE_ADMIN")
        );
    }
    
    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return authorities;
    }
    
    @Override
    public String getPassword() {
        return admin.getPassword();
    }
    
    @Override
    public String getUsername() {
        return admin.getUsername();
    }
    
    @Override
    public boolean isAccountNonExpired() {
        return true;
    }
    
    @Override
    public boolean isAccountNonLocked() {
        return admin.getStatus() != null && admin.getStatus() == 1;
    }
    
    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }
    
    @Override
    public boolean isEnabled() {
        return admin.getStatus() != null && admin.getStatus() == 1;
    }
    
    /**
     * 获取管理员ID
     */
    public Long getAdminId() {
        return admin.getId();
    }
}
