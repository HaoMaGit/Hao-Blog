package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class LearningPath extends BaseEntity {
    private String name;
    private Integer time;
    private String startTime;// 创建时间
    private String endTime;// 更新时间
}
