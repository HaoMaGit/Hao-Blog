package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class TalkUrlRelation extends BaseEntity {
    private Integer talkId;
    private Integer urlId;
}
