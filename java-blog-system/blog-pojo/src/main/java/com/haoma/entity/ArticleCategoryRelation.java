package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class ArticleCategoryRelation extends BaseEntity {
    private Long articleId;
    private Integer categoryId;
}
