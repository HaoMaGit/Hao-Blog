package com.haoma.service;

import com.haoma.dto.MessageDto;
import com.haoma.vo.MessageListVo;

import java.util.List;
import java.util.Map;

/**
 * Description:
 */
public interface MessageService {
    Map<String, List> getMessageList();

    Object getMessageUser(String name);

    List<MessageListVo> getMessage(String content, String name);

    List<MessageListVo> getMessageByName(String name);

    void delMessage(Integer id, MessageDto messageDto);

    void delUser(String name);
}
