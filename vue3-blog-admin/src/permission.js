import router from '@/router'
import {
  useUserStore
} from './stores/user'
// 进度条插件
import nProgress from 'nprogress'
// 样式
import 'nprogress/nprogress.css'

// 路由前置守卫
// 定义白名单不需要token就能访问的
const whiteList = ['/login', '/404']
router.beforeEach(async (to, from, next) => {
  // to到哪里去 from从哪里来 放行
  console.log(from);
  // 当路由前会经过这个回调方法
  // 使用插件开启加载效果
  nProgress.start()
  if (useUserStore().viewToken) {
    next()
    return
  }
  // 判断是否有token
  if (useUserStore().userInfo.token) {
    // 有token不能去登录页
    // 如果要去登录页
    if (to.path === '/login') {
      // 去首页
      next('/')
      nProgress.done()
      return
    } else {
      // 不是去登录页放行
      next()
      return
    }
  } else {
    // 判断是否是不需要登录就可以访问的地方
    if (whiteList.includes(to.path)) {
      next()
      return
    } else {
      // 没有token
      next('/login')
      nProgress.done()
      return
    }
  }
})

// 路由后置守卫
router.afterEach(() => {
  nProgress.done()
})