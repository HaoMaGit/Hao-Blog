package com.haoma.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.haoma.minio.dto.TaskInfoDto;
import com.haoma.minio.entity.UploadTask;
import com.haoma.minio.vo.InitTaskParam;

import java.util.Map;

/**
 * 分片上传-分片任务记录(SysUploadTask)表服务接口
 *
 * @since 2022-08-22 17:47:30
 */
public interface SysUploadTaskService extends IService<UploadTask> {

    /**
     * 根据md5标识获取分片上传任务
      * @param identifier
     * @return
     */
    UploadTask getByIdentifier (String identifier);

    /**
     * 初始化一个任务
     */
    TaskInfoDto initTask (InitTaskParam param);

    /**
     * 获取文件地址
     * @param bucket
     * @param objectKey
     * @return
     */
    String getPath (String bucket, String objectKey);

    /**
     * 获取上传进度
     *
     * @param identifier
     * @return
     */
    TaskInfoDto getTaskInfo (String identifier);

    /**
     * 生成预签名上传url
     * @param bucket 桶名
     * @param objectKey 对象的key
     * @param params 额外的参数
     * @return
     */
    String genPreSignUploadUrl (String bucket, String objectKey, Map<String, String> params);

    /**
     * 合并分片
     * @param identifier
     */
    void merge (String identifier);
}
