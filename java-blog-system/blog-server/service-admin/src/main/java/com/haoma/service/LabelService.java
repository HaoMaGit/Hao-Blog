package com.haoma.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.haoma.dto.LabelDto;
import com.haoma.result.Result;

/**
 * Description:
 */
public interface LabelService {
    IPage pageLabelList(Long page, Long limit, String name);

    Result addLabel(String labelName, String color);

    Result getLabel(Integer id);

    Result update(Integer id, String labelName, String color);

    Result delete(Integer id);

    Result batchDelLabel(LabelDto labelDto);
}
