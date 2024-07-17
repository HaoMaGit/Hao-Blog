package com.haoma.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.haoma.minio.entity.UploadTask;
import org.apache.ibatis.annotations.Mapper;

/**
 * 分片上传-分片任务记录(SysUploadTask)表数据库访问层
 *
 * @since 2022-08-22 17:47:29
 */
@Mapper
public interface SysUploadTaskMapper extends BaseMapper<UploadTask> {

}
