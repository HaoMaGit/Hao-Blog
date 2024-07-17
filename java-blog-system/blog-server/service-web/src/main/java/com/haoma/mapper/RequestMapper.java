package com.haoma.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.haoma.entity.Request;
import org.apache.ibatis.annotations.Mapper;

import java.util.Set;

/**
 * Description:
 */
@Mapper
public interface RequestMapper extends BaseMapper<Request> {
    void deleteByPath(Set<Request> requestList);

}
