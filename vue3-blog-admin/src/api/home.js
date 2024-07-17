import request from "@/utils/request";

const path = '/home'

// 获取统计数量
export const getCountApi = () => {
  return request({
    url: path + '/count'
  })
}

export const getHotApi = () => {
  return request({
    url: path + '/hot'
  })
}

export const getVisitor = () => {
  return request({
    url: path + '/visitor'
  })
}