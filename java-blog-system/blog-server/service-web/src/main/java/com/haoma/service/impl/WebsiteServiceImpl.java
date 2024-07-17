package com.haoma.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.haoma.entity.Website;
import com.haoma.mapper.WebsiteMapper;
import com.haoma.service.WebsiteService;
import org.springframework.stereotype.Service;

/**
 * Description:
 */
@Service
public class WebsiteServiceImpl extends ServiceImpl<WebsiteMapper, Website> implements WebsiteService {
}
