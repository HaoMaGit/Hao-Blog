package com.haoma.dto;


import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * Description:
 */
@Data
public class MessageDto {
    private String UserUrl;
    @NotNull
    private String name;
    @NotNull
    private String content;
}
