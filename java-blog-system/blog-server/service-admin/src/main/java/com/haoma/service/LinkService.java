package com.haoma.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.haoma.dto.LinkAuditDto;
import com.haoma.dto.LinkQueryDto;
import com.haoma.entity.Link;

import java.util.List;

/**
 * Description:
 */
public interface LinkService {
    IPage pageLinkList(Long page, Long limit, LinkQueryDto linkQueryDto);

    void delLink(Integer id);

    void auditLink(Integer status, LinkAuditDto name);

    List<Link> getPendingLink();

}
