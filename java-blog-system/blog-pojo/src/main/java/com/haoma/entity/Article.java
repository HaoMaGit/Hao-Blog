package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class Article extends BaseEntity {
    private Long articleId;

    // 文章标题 需要分词
    private String title;

    // 文章描述 不需要搜索
    private String articleDescribe;

    // 文章名称
    private String categoryName;

    // 文章标签
    private String labelName;

    private String cover;

    // 状态
    private Integer status;

    // 排序
    private Integer sort;

    // 热度
    private Integer hot;

    // 内容
    private String content;
}
