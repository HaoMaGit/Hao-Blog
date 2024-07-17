package com.haoma.exception;

import com.haoma.result.Result;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;

/**
 * Description: 全局异常处理器
 */
@ControllerAdvice // 利用aop对该方法的加强嵌入到方法前或后
public class GlobalException {

    /**
     * 处理全局异常
     *
     * @param e
     * @return
     */
    @ExceptionHandler(Exception.class)
    @ResponseBody
    public Result error(Exception e) {
        e.printStackTrace();
        return Result.error("数据异常请联系管理员");
    }

    /**
     * 处理自定义异常
     *
     * @param e
     * @return
     */
    @ExceptionHandler(BlogException.class)
    @ResponseBody
    public Result BlogError(BlogException e){
        return Result.error(e.getMessage());
    }
}
