<script setup>
import { ref, watch } from 'vue'
import { useRoute } from 'vue-router';
// 初始化激活状态
let activeIndex = ref('/home')
const route = useRoute()
// 如果你的路由可能在组件之外改变（比如通过浏览器的前进后退按钮），也可以添加一个watcher
watch(
  // 监听路由的变化
  () => route.path,
  // 当路由变化后
  newPath => {
    activeIndex.value = newPath;
  },
  // 立即执行一次
  { immediate: true }
);
</script>

<template>
  <div class="sidebar">
    <!-- logo区域 -->
    <div>
      <h2>
        Hao's Blog
      </h2>
    </div>
    <!-- 菜单 -->
    <el-menu unique-opened="true" @route-change="handleRouteChange" :default-active="activeIndex" router
      text-color="#626a73" class="el-menu-vertical-demo">
      <el-menu-item index="/home">
        <template #title>
          <i class="iconfont icon-shouye"></i>
          <span>首页</span>
        </template>
      </el-menu-item>
      <el-sub-menu index="1">
        <template #title>
          <i class="iconfont icon-shuoshuo"></i>
          <span>说说</span>
        </template>
        <el-menu-item index="/talk">说说管理</el-menu-item>
        <el-menu-item index="/talk/user">用户管理</el-menu-item>
      </el-sub-menu>
      <el-menu-item index="/message">
        <i class="iconfont icon-liuyan"></i>
        <span>留言</span>
      </el-menu-item>
      <el-menu-item index="/link">
        <i class="iconfont icon-youqinglianjie"></i>
        <span>友链</span>
      </el-menu-item>
      <el-sub-menu index="3">
        <template #title>
          <i class="iconfont icon-16"></i>
          <span>文章</span>
        </template>
        <el-menu-item index="/article/pigeonhole">归档管理</el-menu-item>
        <el-menu-item index="/article/category">分类管理</el-menu-item>
        <el-menu-item index="/article/label">标签管理</el-menu-item>
      </el-sub-menu>
      <el-sub-menu index="5">
        <template #title>
          <i class="iconfont icon-geren1"></i>
          <span>个人</span>
        </template>
        <el-menu-item index="/personage/about">关于我</el-menu-item>
        <el-menu-item index="/personage/learning">学习路</el-menu-item>
        <el-menu-item index="/personage/photo">相册管理</el-menu-item>
      </el-sub-menu>
      <el-menu-item index="/website">
        <i class="iconfont icon-xinxi"></i>
        <span>网站</span>
      </el-menu-item>
    </el-menu>

  </div>
</template>

<style lang="scss">
.el-menu-vertical-demo {
  background-color: transparent;
  color: #626a73;
  width: 180px;
  font-weight: bold;
  border: none;

  .el-menu-item:hover {
    background-color: #0f1922 !important;
  }


  .el-sub-menu {
    .el-menu {
      .el-menu-item {
        background: #131f2b;
      }
    }
  }





}

h2 {
  font-size: 24px;
  text-shadow: 1px 1px 2px #85cdff;
  color: #85cdff;
  font-style: italic;
  margin: 34px 0 30px 18px;
}

i {
  margin-left: 28px;
  margin-right: 6px;
}
</style>