package com.haoma.dto;

import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class ArticleDto {
    private String title;
    private String labelName;
    private String categoryName;
    private List<String> dateArray;
    private Integer status;
}
