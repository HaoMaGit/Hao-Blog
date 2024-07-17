package com.haoma.service;

import com.haoma.entity.AboutMe;

/**
 * Description:
 */
public interface AboutMeService {
    AboutMe getAboutMe();

    void updateAboutMe(AboutMe aboutMe);

    void delTechnology(Integer id);

    void addTechnology(String name);
}
