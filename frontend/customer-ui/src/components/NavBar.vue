<template>
  <div class="navbar" :style="{ background: gradientBg }">
    <div class="navbar-content safe-area-top">
      <div class="navbar-left" @click="handleBack">
        <van-icon v-if="showBack" name="arrow-left" :size="20" />
      </div>
      <div class="navbar-title">{{ title }}</div>
      <div class="navbar-right">
        <slot name="right"></slot>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Icon as VanIcon } from 'vant'
import { useRouter } from 'vue-router'

interface Props {
  title?: string
  showBack?: boolean
  gradientBg?: string
}

const props = withDefaults(defineProps<Props>(), {
  title: '优选每日鲜',
  showBack: true,
  gradientBg: 'var(--primary-gradient)'
})

const router = useRouter()

const handleBack = () => {
  if (props.showBack) {
    router.back()
  }
}
</script>

<style scoped>
.navbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: var(--z-sticky);
  box-shadow: 0 2px 12px rgba(102, 126, 234, 0.15);
}

.navbar-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 46px;
  padding: 0 var(--spacing-md);
  color: white;
}

.navbar-left,
.navbar-right {
  width: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.navbar-left {
  cursor: pointer;
  transition: transform var(--transition-fast);
}

.navbar-left:active {
  transform: scale(0.95);
}

.navbar-title {
  flex: 1;
  text-align: center;
  font-size: var(--text-lg);
  font-weight: 600;
  letter-spacing: 0.5px;
}

.navbar-right {
  justify-content: flex-end;
}
</style>
