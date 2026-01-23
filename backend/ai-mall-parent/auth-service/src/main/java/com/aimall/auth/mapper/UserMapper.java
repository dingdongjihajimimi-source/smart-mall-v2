package com.aimall.auth.mapper;

import com.aimall.auth.entity.User;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * User Mapper Interface
 */
@Mapper
public interface UserMapper extends BaseMapper<User> {
}
