package com.haoma.service;

import com.haoma.vo.PhotoVo;

import java.util.List;

/**
 * Description:
 */
public interface PhotoService {
    List<PhotoVo> getPhotoById(Integer id);
}
