/* eslint-env node */
module.exports = {
  root: true,
  'extends': [
    'plugin:vue/vue3-essential',
    'eslint:recommended'
  ],
  parserOptions: {
    ecmaVersion: 'latest'
  },
  // 配置不需要校验名称
  rules:{
    'vue/multi-word-component-names': 0,
  }
}
