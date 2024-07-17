package com.haoma.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.haoma.common.BaseEntity;
import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class AboutMe extends BaseEntity {

    private String time;
    private String school;
    private String major;
    private String experience;
    private String chicken;
    @TableField(exist = false)
    List<Technology> technology;
}
