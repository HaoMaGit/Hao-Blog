package com.haoma.vo;

import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class ClassifyVo {
    private Integer id;
    private String categoryName;
    private Integer count;
    private List<HotArticleVo> hotArticleVoList;
}
