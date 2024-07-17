package com.haoma.entity;

import com.haoma.common.BaseEntity;
import lombok.Data;

/**
 * Description:
 */
@Data
public class Website extends BaseEntity {

    private String avatar;
    private String background;
    private String signature;
    private String footerSignature;
}
