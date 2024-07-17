package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description: 标签实体
 */
@Data
public class Label extends BaseEntity {

    private String LabelName;
    private Integer labelCount;
    private String btColor;
}
