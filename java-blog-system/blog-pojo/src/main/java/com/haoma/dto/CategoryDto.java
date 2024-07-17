package com.haoma.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;


/**
 * Description:
 */
@Data
public class CategoryDto {

    @NotNull
    private String name;
    @NotNull
    private String cover;
}
