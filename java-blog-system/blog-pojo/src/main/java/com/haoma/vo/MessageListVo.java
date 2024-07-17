package com.haoma.vo;

import lombok.Data;

/**
 * Description:
 */
@Data
public class MessageListVo {
    private String id;
    private String userUrl;
    private String name;
    private String content;
    private String createTime;// 创建时间
    private String updateTime;// 更新时间
}
