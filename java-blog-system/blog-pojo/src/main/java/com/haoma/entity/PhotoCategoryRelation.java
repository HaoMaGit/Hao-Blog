package com.haoma.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description: 相册和分类的关系表
 */
@Data
public class PhotoCategoryRelation extends BaseEntity {
    private Integer categoryId;
    private Integer photoId;
}
