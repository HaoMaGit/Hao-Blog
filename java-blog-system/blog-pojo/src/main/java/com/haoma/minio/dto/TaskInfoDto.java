package com.haoma.minio.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import lombok.experimental.Accessors;

/**
 * Description: 获取上传任务
 */
@Data
@ToString
@NoArgsConstructor
@AllArgsConstructor
@Accessors(chain = true)
public class TaskInfoDto {
    // 文件是否上传
    private Boolean finished;
    // 文件地址
    private String path;
    // 任务记录信息
    private TaskRecordDTO taskRecord;
}

