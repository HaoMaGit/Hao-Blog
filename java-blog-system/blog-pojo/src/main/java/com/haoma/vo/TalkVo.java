package com.haoma.vo;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.TableField;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * Description: 查询的返回vo对象
 */
@Data
public class TalkVo {
    // 说说id
    private Integer id;
    // 说说内容
    private String content;
    // 说说的创建时间
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime tCreateTime;
    // 说说的点赞数量
    private Integer likeCount;
    // 评论
    private String comment;
    // 评论id
    private Integer commentId;
    // 说说的评论数量
    private Integer commentCount;
    // 评论是否删除
    private Integer isDeleted;
    // 说说图片
    private String url;
    // 评论创建时间
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime tcCreateTime;
    // 评论的用户名
    private String name;
    // 评论的头像
    private String userUrl;

}
