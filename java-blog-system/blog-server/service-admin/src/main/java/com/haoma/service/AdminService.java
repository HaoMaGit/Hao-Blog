package com.haoma.service;

import com.haoma.dto.AdminDto;
import com.haoma.entity.Admin;
import com.haoma.result.Result;
import org.springframework.web.multipart.MultipartFile;

/**
 * Description:
 */
public interface AdminService {
    Result login(Admin admin);

    Result logout();

    Result reset(AdminDto adminDto);

    String fileUpload(MultipartFile multipartFile);

    Admin onView();

}
