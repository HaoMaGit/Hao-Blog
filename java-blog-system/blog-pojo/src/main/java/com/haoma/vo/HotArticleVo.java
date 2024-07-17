package com.haoma.vo;

import lombok.Data;

/**
 * Description:
 */
@Data
public class HotArticleVo {
    private Long id;
    private String title;
    private String cover;
    private String describe;
    private String createTime;
    private Long total;
}
