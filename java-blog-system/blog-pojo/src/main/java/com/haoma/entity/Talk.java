package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class Talk extends BaseEntity {

    private String content;
    private Integer likeCount;
    private Integer commentCount;
    private Integer status;
}
