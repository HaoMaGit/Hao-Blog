package com.haoma.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * Description: 友链审核信息DTO
 */
@Data
public class LinkAuditDto {
    @NotNull
    private String LinkAddress;
    @NotNull
    private String message;
}
