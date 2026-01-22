<template>
  <div class="tabbar safe-area-bottom">
    <div
      v-for="item in tabs"
      :key="item.path"
      class="tabbar-item"
      :class="{ active: isActive(item.path) }"
      @click="handleClick(item.path)"
    >
      <div class="tabbar-icon">
        <van-icon :name="isActive(item.path) ? item.activeIcon : item.icon" :size="24" />
        <transition name="bounce">
          <div v-if="isActive(item.path)" class="icon-dot"></div>
        </transition>
      </div>
      <div class="tabbar-text">{{ item.text }}</div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Icon as VanIcon } from 'vant'
import { useRouter, useRoute } from 'vue-router'
import { computed } from 'vue'

interface TabItem {
  path: string
  icon: string
  activeIcon: string
  text: string
}

const tabs: TabItem[] = [
  {
    path: '/',
    icon: 'home-o',
    activeIcon: 'home-o',
    text: '首页'
  },
  {
    path: '/products',
    icon: 'apps-o',
    activeIcon: 'apps-o',
    text: '分类'
  },
  {
    path: '/cart',
    icon: 'shopping-cart-o',
    activeIcon: 'shopping-cart-o',
    text: '购物车'
  },
  {
    path: '/profile',
    icon: 'user-o',
    activeIcon: 'user-o',
    text: '我的'
  }
]

const router = useRouter()
const route = useRoute()

const isActive = (path: string) => {
  return route.path === path
}

const handleClick = (path: string) => {
  if (route.path !== path) {
    router.push(path)
  }
}
</script>

<style scoped>
.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  background: white;
  border-top: 1px solid var(--border-color);
  box-shadow: 0 -2px 12px rgba(0, 0, 0, 0.08);
  z-index: var(--z-fixed);
}

.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: var(--spacing-sm) 0;
  cursor: pointer;
  transition: all var(--transition-fast);
  position: relative;
}

.tabbar-item:active {
  transform: scale(0.95);
}

.tabbar-icon {
  position: relative;
  margin-bottom: 4px;
  color: var(--text-secondary);
  transition: all var(--transition-base);
}

.tabbar-item.active .tabbar-icon {
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  transform: translateY(-2px);
}

.icon-dot {
  position: absolute;
  bottom: -6px;
  left: 50%;
  transform: translateX(-50%);
  width: 4px;
  height: 4px;
  border-radius: 50%;
  background: var(--primary-gradient);
}

.tabbar-text {
  font-size: var(--text-xs);
  color: var(--text-secondary);
  transition: all var(--transition-base);
  font-weight: 500;
}

.tabbar-item.active .tabbar-text {
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  font-weight: 600;
}

.bounce-enter-active {
  animation: bounce 0.5s;
}

@keyframes bounce {
  0% {
    transform: translateX(-50%) scale(0);
  }
  50% {
    transform: translateX(-50%) scale(1.2);
  }
  100% {
    transform: translateX(-50%) scale(1);
  }
}
</style>
