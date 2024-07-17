package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class PhotoCategory extends BaseEntity {

    private String name;
    private String cover;
    private Integer count;
}
