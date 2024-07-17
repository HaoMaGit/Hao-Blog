<script setup>
import AppSidebar from './components/AppSidebar.vue'
import { useUserStore } from '@/stores/user'
import router from '@/router'
import { ElMessage } from 'element-plus';
import { ref, onMounted, computed } from 'vue'
import { update } from '@/api/login';
import { getPendingLink } from '@/api/link'
// 实例化仓库
const userStore = useUserStore()
// 退出登录
const onLogout = async () => {
  try {
    // 清除用户信息（包括异步的 logout 操作）  
    await userStore.clearUserInfo();
    // 跳转到登录页  
    router.replace('/login');
    // 显示成功消息（可以在路由跳转后通过 Vue 的事件系统来触发）  
    ElMessage.success('退出登录成功');
  } catch (error) {
    // 处理错误  
    console.error('Logout failed:', error);
  }
}

// 表单弹层
const isGerenDialog = ref(false)
// 个人信息
const userInfoForm = ref({})
// 点击了个人信息
const onGeren = () => {
  isGerenDialog.value = true
  userInfoForm.value = userStore.userInfo
}

onMounted(() => {
  userInfoForm.value = userStore.userInfo
})

// 关闭弹层
const onClose = () => {
  isGerenDialog.value = false
}

// 卡片
const isShowCard = ref(false)

// 文件上传成功的回调
const handleAvatarSuccess = (response) => {
  userInfoForm.value.photoUrl = response.data
}
// token
const headers = {
  authorization: userStore.userInfo.token
}

// 点击了确认
const handleOk = async () => {
  // 调用修改接口
  await update({ ...userInfoForm.value })
  ElMessage.success('修改成功')
  isGerenDialog.value = false
}
// 待审批信息
const pendingLinkList = ref([])
// 获取审核信息
const getApply = async () => {
  const res = await getPendingLink()
  pendingLinkList.value = res.data
}
// 点击了去处理
const onCard = (name) => {
  isShowCard.value = false
  router.push({ name: 'link', query: { name: name } })

}
onMounted(() => {
  getApply()
})
const isHidden = computed(() => {
  return pendingLinkList.value.length === 0
})
</script>
<template>
  <div class="common-layout">
    <!-- 布局容器 -->
    <el-container>
      <!-- 侧边栏 -->
      <el-aside width="170px">
        <!-- 侧边栏区域 -->
        <AppSidebar />
      </el-aside>
      <el-container>
        <!-- 头部 -->
        <el-header>
          <!-- 当前状态 -->
          <div class="state">
            <p v-if="userInfoForm.photoUrl">当前状态:<span>管理员</span> </p>
            <p v-else>当前状态:<span>访客</span> </p>
          </div>
          <!-- 通知 -->
          <el-badge is-dot class="item" :hidden="isHidden">
            <i class="iconfont icon-tongzhi" @click="isShowCard = true, getApply()"></i>
          </el-badge>
          <!-- 头像 -->
          <div class="img-box">
            <el-dropdown trigger="hover">
              <img v-if="userInfoForm.photoUrl" :src="userInfoForm.photoUrl" alt="">
              <img v-else src="../../assets/images/c1105a00eacd48dea483bb16b9efc363H.png" alt="">
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item @click="onGeren">
                    个人信息
                  </el-dropdown-item>
                </el-dropdown-menu>
                <el-dropdown-menu>
                  <el-dropdown-item @click="onLogout">
                    退出登录
                  </el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </div>
          <!-- 昵称 -->
          <span>Hao</span>
        </el-header>
        <div class="container">
          <!-- 主体区域 -->
          <router-view />
        </div>
      </el-container>
    </el-container>
  </div>

  <!-- 个人信息 -->
  <el-dialog title="个人信息" center width="600px" v-model="isGerenDialog" @close="onClose">
    <!-- 头像部分 -->
    <el-upload class="avatar-uploader" action="/prod-api/admin/user/fileUpload" show-file-list="false"
      :on-success="handleAvatarSuccess" :headers="headers">
      <img v-if="userStore.userInfo.photoUrl" :src="userStore.userInfo.photoUrl" class="avatar" />
      <i v-else class="icon iconfont icon-jia"></i>
    </el-upload>
    <!-- 表单部分 -->
    <el-form-item label="用户名" label-width="100px">
      <el-input v-model="userInfoForm.username"></el-input>
    </el-form-item>
    <el-form-item label="密码" label-width="100px">
      <el-input v-model="userInfoForm.password" type="password" disabled></el-input>
    </el-form-item>
    <el-form-item label="创建时间" label-width="100px">
      <el-input v-model="userInfoForm.createTime" disabled> </el-input>
    </el-form-item>
    <el-form-item label="修改时间" label-width="100px">
      <el-input v-model="userInfoForm.updateTime" disabled> </el-input>
    </el-form-item>
    <template #footer>
      <div class="dialog-footer">
        <el-button size="small" @click="onClose">取 消</el-button>
        <el-button size="small" type="primary" @click="handleOk" v-permissionDirective>确 定</el-button>
      </div>
    </template>
  </el-dialog>
  <!-- 审核卡片 -->
  <el-dialog title="消息通知" width="600px" v-model="isShowCard" @close="onClose">
    <el-card style="width: 520px" shadow="hover" v-for="item in pendingLinkList" :key="item">
      <div class="sp">
        <div class="tx-box">
          <img :src="item.linkUrl" alt="">
        </div>
        <span style="font-weight: 500;">{{ item.name }}发起友链申请</span>
      </div>
      <el-button size="small" type="primary" @click="onCard(item.name)">去处理</el-button>
    </el-card>
  </el-dialog>
</template>
<style lang="scss" scoped>
.el-card {
  margin: 10px;
  height: 100px;

  .sp {
    display: flex;
    width: 400px;
    align-items: center;

    .tx-box {
      margin-right: 10px;
      width: 50px;
      height: 50px;
      display: flex;

      img {
        width: 50px;
        height: 50px;
        object-fit: cover;
      }
    }
  }

  .el-button {
    margin-left: 430px;
  }
}

.avatar-uploader {
  border: 1px dashed #cdd0d6;
  width: 139px;
  height: 139px;
  display: block;
  margin: 10px 0 10px 200px;
  background-color: #fafafa;
  overflow: hidden;

  .avatar {
    width: 138px;
    height: 138px;
    object-fit: cover;
    padding: 1px;
  }

  &:hover {
    border-color: #409eff;

    .icon {
      color: #409eff;
    }
  }

  .icon {
    margin: 43px 0 0 45px;
    font-size: 40px;
    color: #8c939d;
  }

}




.el-aside {
  background: linear-gradient(135deg, #292a3a, #536976);
  height: 1;
}

.el-header {
  background-color: #131f2b;
  height: 38px;
  display: flex;
  justify-content: end;
  align-items: center;
  width: 1366px;

  .state {
    margin-right: 680px;
    width: 500px;

    p {
      font-size: 13px;
      color: #626a73;
      font-weight: bold;
      margin-right: 0px;

      span {
        font-size: 14px;
        color: #3fa8db;
        font-weight: normal;
      }
    }
  }

  .item {
    i:hover {
      color: #3fa8db;
    }
  }

  .img-box {
    margin-left: 23px;
    width: 30px;
    height: 30px;
    border-radius: 50%;

    img {
      height: 30px;
      width: 30px;
      object-fit: cover;
      border-radius: 50%;
    }

  }

  i {
    font-size: 24px;
    color: #626a73;
  }

  span {
    margin-left: 15px;
    margin-right: 20px;
    font-size: 17px;
    color: #626a73;
    font-weight: bold;
  }
}

.container {
  background-color: #eaeef2;
  padding: 15px 20px;
  width: 100%;
  height: 100vh;
}
</style>