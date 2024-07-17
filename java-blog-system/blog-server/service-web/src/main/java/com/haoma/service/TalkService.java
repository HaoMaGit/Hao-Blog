package com.haoma.service;

import com.haoma.entity.TalkUser;
import com.haoma.vo.AllTalkVo;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Description:
 */
public interface TalkService {
    List<AllTalkVo> getTalkList();

    Integer saveUserTalk(TalkUser talkUser);

    String fileUpload(MultipartFile multipartFile);

    void updateLike(Integer id, Integer status, Integer talkId);

    Integer getIsLike(Integer id, Integer talkId);

    void comment(Integer id, Integer talkId, String remork);
}
