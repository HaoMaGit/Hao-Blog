package com.haoma.entity;


import com.haoma.common.BaseEntity;
import lombok.Data;
import org.springframework.validation.annotation.Validated;

import javax.validation.constraints.NotNull;

/**
 * Description: 友链实体
 */
@Data
@Validated
public class Link extends BaseEntity {

    @NotNull
    private String name;
    @NotNull
    private String LinkUrl;
    @NotNull
    private String LinkAddress;
    @NotNull
    private String Description;
    @NotNull
    private String identification;
    private Integer status;
}
