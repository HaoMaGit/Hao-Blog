package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class ArticleLabelRelation extends BaseEntity {

    private Long articleId;
    private Integer labelId;
}
