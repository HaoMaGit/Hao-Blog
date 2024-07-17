package com.haoma.vo;

import com.haoma.common.BaseEntity;
import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class TalkImageVo extends BaseEntity {

    private String content;
    private Integer likeCount;
    private Integer commentCount;
    private List<String> urlList;
}
