package com.haoma.service;

import com.haoma.dto.MessageDto;
import com.haoma.entity.MessageDb;
import com.haoma.vo.MessageVo;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Description:
 */
public interface MessageService {
    List<MessageVo> queryAllMessage();

    void addMessageUser(MessageDb messageDb);

    String fileUpload(MultipartFile multipartFile);

    void sendMessage(MessageDto messageDto);
}
