package com.haoma.exception;

import lombok.Data;

/**
 * Description: 自定义异常
 */
@Data
public class BlogException extends RuntimeException{

    // 自定义异常
    public BlogException(String message){
        // 传递异常信息
        super(message);
    }
}
