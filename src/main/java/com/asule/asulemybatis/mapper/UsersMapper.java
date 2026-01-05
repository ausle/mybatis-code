package com.asule.asulemybatis.mapper;

import com.asule.asulemybatis.bean.Users;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UsersMapper {
    Users selectByPrimaryKey(Integer id);
}