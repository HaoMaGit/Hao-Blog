package com.haoma.vo;

import com.haoma.dto.LikeDto;
import com.haoma.entity.Talk;
import lombok.Data;

import java.util.List;
import java.util.Set;

/**
 * Description:
 */
@Data
public class AllTalkVo {
    // 说说
    private Talk talk;
    // 说说的图片
    private Set<String> urlList;
    // 该说说的评论集合
    private List<CommentVo> commentList;
    // 说说的点赞用户集合
    private List<LikeDto> talkUserList;
}
