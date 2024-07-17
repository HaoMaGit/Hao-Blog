package com.haoma.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description: 管理员实体
 */
@Data
public class Admin extends BaseEntity {

    private String username;
    private String password;
    private String photoUrl;
    @TableField(exist = false)
    private String token;
}
