package com.haoma.dto;


import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * Description:
 */
@Data
public class PhotoDto {
    @NotNull
    private String photoUrl;
}
