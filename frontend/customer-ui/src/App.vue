<template>
  <div id="app">
    <router-view v-slot="{ Component }">
      <transition name="fade" mode="out-in">
        <component :is="Component" />
      </transition>
    </router-view>
    
    <!-- AI 客服悬浮窗 -->
    <AiChat />
    
    <!-- 烟花彩蛋 -->
    <FireworksShow :show="isIdle" @close="clearIdle" />
  </div>
</template>

<script setup lang="ts">
import AiChat from './components/AiChat.vue'
import FireworksShow from './components/FireworksShow.vue'
import { useIdleTimer } from './composables/useIdleTimer'

// 30秒闲置触发烟花彩蛋
const { isIdle, clearIdle } = useIdleTimer(30000)
</script>

<style>
.fade-enter-active,
.fade-leave-active {
  transition: opacity var(--transition-base);
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}

#app {
  min-height: 100vh;
  background: linear-gradient(180deg, #f9fafb 0%, #ffffff 100%);
}
</style>
