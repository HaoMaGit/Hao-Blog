package com.haoma.vo;

import lombok.Data;

import java.util.List;

/**
 * Description:
 */
@Data
public class PhotoVo {
    private String time;
    private List<String> photoUrlList;
}
