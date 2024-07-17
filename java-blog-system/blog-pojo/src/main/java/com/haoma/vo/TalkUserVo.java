package com.haoma.vo;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class TalkUserVo extends BaseEntity {
    private String name;
    private String userUrl;
    private Integer likeCount;
    private Integer commentCount;
}
