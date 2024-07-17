package com.haoma.dto;


import lombok.Data;

import javax.validation.constraints.NotNull;
import java.util.List;

/**
 * Description:
 */
@Data
public class TalkDto {
    @NotNull
    private String content;
    @NotNull
    private List<UrlDto> fileList;
    @NotNull
    private Integer status;
}
