package com.haoma.service;

import com.haoma.dto.LinkAuditDto;

/**
 * Description:
 */
public interface LinkApplyForService {
    void auditSuccess(LinkAuditDto id);

    void auditFail(LinkAuditDto id);
}
