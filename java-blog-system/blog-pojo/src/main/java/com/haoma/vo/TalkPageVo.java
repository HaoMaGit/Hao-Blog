package com.haoma.vo;

import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class TalkPageVo {
    private List<TalkUserVo> records;
    private Integer total;
}
