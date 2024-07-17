package com.haoma.entity;


import com.baomidou.mybatisplus.annotation.TableName;
import com.haoma.common.BaseEntity;
import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * Description: 留言信息
 */
@Data
@TableName("message")
public class MessageDb extends BaseEntity {
    @NotNull
    private String UserUrl;
    @NotNull
    private String name;
}
