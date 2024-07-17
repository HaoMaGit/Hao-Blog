import {
  fileURLToPath,
  URL
} from 'node:url'

import {
  defineConfig
} from 'vite'
import vue from '@vitejs/plugin-vue'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    vue(),
  ],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src',
        import.meta.url))
    }
  },
  server: {
    // 项目启动不需要自动打开
    client: {
      overlay: false
    },
    port: 9777,
    // TODO 后端接口地址
    proxy: {
      '/api': {
        target: 'http://localhost:9800', // 代理目标服务器的地址  
        changeOrigin: true, // 如果需要跨域，设置为 true  
        // 使后台不需要带api
        pathRewrite: {
          '^/api': ''
        }
      }
    },
  }
 
})