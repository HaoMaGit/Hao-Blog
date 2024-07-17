package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description: 友链申请信息
 */
@Data
public class LinkApplyFor extends BaseEntity {
    private String name;
    private String url;
    private String message;
    private Integer linkId;
    private Integer status;
}
