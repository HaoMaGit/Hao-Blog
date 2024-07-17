package com.haoma.entity;


import com.baomidou.mybatisplus.annotation.TableField;
import com.haoma.common.BaseEntity;
import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * Description:
 */
@Data
public class TalkUser extends BaseEntity {
    @NotNull
    @TableField("user_url")
    private String avatar;
    @NotNull
    @TableField("name")
    private String userName;

}
