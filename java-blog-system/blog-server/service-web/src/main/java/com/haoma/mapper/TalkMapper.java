package com.haoma.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.haoma.entity.Talk;
import com.haoma.vo.TalkVo;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * Description:
 */
@Mapper
public interface TalkMapper extends BaseMapper<Talk> {
    List<TalkVo> getTalkList();

}
