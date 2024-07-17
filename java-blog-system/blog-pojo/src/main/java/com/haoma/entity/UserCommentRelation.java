package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class UserCommentRelation extends BaseEntity {

    private Integer userId;
    private Integer commentId;

}
