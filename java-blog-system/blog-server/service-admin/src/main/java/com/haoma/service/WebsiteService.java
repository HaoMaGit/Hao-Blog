package com.haoma.service;

import com.haoma.entity.Website;
import org.springframework.web.multipart.MultipartFile;

/**
 * Description:
 */
public interface WebsiteService {
    String fileUpload(Integer type, MultipartFile multipartFile);

    void updateWebsite(Website website);

    Website getWebsite();
}
