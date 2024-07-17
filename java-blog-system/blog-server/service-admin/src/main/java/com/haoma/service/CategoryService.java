package com.haoma.service;

import com.baomidou.mybatisplus.core.metadata.IPage;

/**
 * Description:
 */
public interface CategoryService{
    IPage pageCategoryList(Long page, Long limit, String name);

    void delCategory(Integer id);

    void updateCategory(Integer id, String name);

    void saveCategory(String name);
}
