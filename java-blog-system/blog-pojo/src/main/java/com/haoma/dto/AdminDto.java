package com.haoma.dto;

import lombok.Data;

/**
 * Description: 管理员DTO
 */
@Data
public class AdminDto {
    private String username;
    private String password;
    private String repassword;
    private String photoUrl;
}
