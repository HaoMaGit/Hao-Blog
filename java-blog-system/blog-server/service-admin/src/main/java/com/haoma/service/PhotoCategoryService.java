package com.haoma.service;

import com.haoma.dto.CategoryDto;
import com.haoma.entity.PhotoCategory;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Description:
 */
public interface PhotoCategoryService {
    List<PhotoCategory> getPhotoCategory();

    String fileUpload(MultipartFile multipartFile);

    void saveCategory(CategoryDto categoryDto);

    void delCategory(Integer id);

    void updateCategory(Integer id, CategoryDto categoryDto);

    PhotoCategory getCategory(Integer id);

}
