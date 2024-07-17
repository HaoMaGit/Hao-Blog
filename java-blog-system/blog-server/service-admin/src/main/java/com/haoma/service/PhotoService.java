package com.haoma.service;

import com.haoma.dto.PhotoDto;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Description:
 */
public interface PhotoService{
    void photoUpload(Integer id, MultipartFile multipartFile);

    List<String> getPhotoById(Integer state, Integer id);

    void delPhoto(PhotoDto photoDto);

    void concealPhoto(Integer state, PhotoDto photoDto);

    List<String> getVideoList(Integer state);


}
