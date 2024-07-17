package com.haoma.service;

import com.haoma.entity.AboutMe;
import com.haoma.entity.LearningPath;

import java.util.List;

/**
 * Description:
 */
public interface AboutMeService {
    AboutMe getAboutMe();


    List<LearningPath> getLearningPath();

}
