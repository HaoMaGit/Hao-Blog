package com.haoma.minio.dto;

import cn.hutool.core.bean.BeanUtil;
import com.amazonaws.services.s3.model.PartSummary;
import com.haoma.minio.entity.UploadTask;
import lombok.Data;
import lombok.ToString;
import lombok.experimental.Accessors;

import java.util.List;

/**
 * Description: 任务记录
 */
@Data
@ToString
@Accessors(chain = true)
public class TaskRecordDTO extends UploadTask {
    // 已上传完的分片
    private List<PartSummary> exitPartList;

    public static TaskRecordDTO convertFromEntity(UploadTask task) {
        TaskRecordDTO dto = new TaskRecordDTO();
        BeanUtil.copyProperties(task, dto);
        return dto;
    }
}
