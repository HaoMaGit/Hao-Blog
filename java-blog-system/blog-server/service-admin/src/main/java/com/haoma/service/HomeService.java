package com.haoma.service;

import java.util.List;
import java.util.Map;

/**
 * Description:
 */
public interface HomeService {
    Map<String, Long> getCount();

    Map<String, List<Object>> getHotTop8();

    Map<String, List<Object>> getVisitor();
}
