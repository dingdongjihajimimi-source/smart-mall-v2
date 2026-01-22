<template>
  <div id="app">
    <router-view></router-view>
    
    <!-- 烟花彩蛋 -->
    <FireworksShow :show="isIdle" @close="clearIdle" />
  </div>
</template>

<script setup lang="ts">
import FireworksShow from './components/FireworksShow.vue'
import { useIdleTimer } from './composables/useIdleTimer'

// 30秒闲置触发烟花彩蛋
const { isIdle, clearIdle } = useIdleTimer(30000)
</script>

<style>
#app {
  width: 100%;
  height: 100vh;
}
</style>
