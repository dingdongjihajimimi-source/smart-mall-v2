package com.aimall.auth.security;

import com.aimall.auth.entity.User;
import com.aimall.common.enums.MembershipTier;
import lombok.Getter;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.Collections;

/**
 * 自定义UserDetails实现
 * 集成用户会员等级到Spring Security权限体系
 */
@Getter
public class CustomUserDetails implements UserDetails {
    
    private final User user;
    private final Collection<? extends GrantedAuthority> authorities;
    
    public CustomUserDetails(User user) {
        this.user = user;
        
        // 根据会员等级设置权限
        String role = user.getMembershipTier();
        if (role == null || role.isEmpty()) {
            // 如果没有设置会员等级，根据growth自动计算
            user.calculateAndUpdateTier();
            role = user.getMembershipTier();
        }
        
        // 将会员等级转换为Spring Security的Authority
        // 格式: ROLE_BRONZE_MEMBER, ROLE_GOLD_MEMBER, ROLE_DIAMOND_MEMBER
        this.authorities = Collections.singletonList(
            new SimpleGrantedAuthority("ROLE_" + role)
        );
    }
    
    @Override
   public Collection<? extends GrantedAuthority> getAuthorities() {
        return authorities;
    }
    
    @Override
    public String getPassword() {
        return user.getPassword();
    }
    
    @Override
    public String getUsername() {
        return user.getUsername();
    }
    
    @Override
    public boolean isAccountNonExpired() {
        return true;
    }
    
    @Override
    public boolean isAccountNonLocked() {
        return user.getStatus() != null && user.getStatus() == 1;
    }
    
    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }
    
    @Override
    public boolean isEnabled() {
        return user.getStatus() != null && user.getStatus() == 1;
    }
    
    /**
     * 获取会员等级
     */
    public MembershipTier getMembershipTier() {
        return user.getMembershipTierEnum();
    }
    
    /**
     * 获取用户ID
     */
    public Long getUserId() {
        return user.getId();
    }
}
