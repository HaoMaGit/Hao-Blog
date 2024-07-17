<script setup>
defineProps({
  title: String
})
</script>

<template>
  <div class="div">
    <el-card class="card">
      <template #header>
        <div class="card-header">
          <span style="color: #131f2b;font-weight: bold;">{{ title }}</span>
        </div>
      </template>
      <slot name="content"></slot>
    </el-card>
  </div>
</template>
<style lang='scss' scoped>
.card {
  width: 1325px;
  background-color: #fff;
  border: none;
  height: 675px;
  border-radius: 6px;
}
</style>