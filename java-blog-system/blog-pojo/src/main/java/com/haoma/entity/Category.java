package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class Category extends BaseEntity {
    private String name;
    private Integer count;
}
