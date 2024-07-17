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
    client: {
      overlay: false
    },
    port: 9778,
    // TODO 后端接口地址
    proxy: {
      '/api': {
        target: 'http://localhost:9779', // 代理目标服务器的地址  
        changeOrigin: true, // 如果需要跨域，设置为 true  
        // 使后台不需要带api
        pathRewrite: {
          '^/api': ''
        }
      }
    }
  }
})