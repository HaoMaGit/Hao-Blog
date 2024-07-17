package com.haoma.service;

import com.haoma.entity.Link;
import com.haoma.vo.LinkApplyForVo;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Description:
 */
public interface LinkService  {
    String fileUpload(MultipartFile multipartFile);

    String applyForLink(Link link);

    LinkApplyForVo queryApply(String linkAddress);

    List<Link> list();

    void update(Link link);
}
