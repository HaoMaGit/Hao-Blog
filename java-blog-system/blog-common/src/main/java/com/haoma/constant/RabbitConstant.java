package com.haoma.constant;

/**
 * Description: mq常量
 */
public class RabbitConstant {
    // 友链审核
    // 交换机用于将信息转发到队列中消费
    public static final String EXCHANGE_LINK_AUDIT = "blog.link.audit";
    // 路由键用于将消息发送到交换机时指定的一个字符串标识用于发送到指定的交换机
    public static final String ROUTING_LINK_SUCCESS = "blog.link.success";
    public static final String ROUTING_LINK_FAIL = "blog.link.fail";
    // 队列用于存储交换机的消息等待消费者消费
    public static final String QUEUE_LINK_SUCCESS = "blog.link.success";
    public static final String QUEUE_LINK_FAIL = "blog.link.fail";
}
