<template>
  <div class="sidebar">
    <div class="sidebar-logo">
      <span class="logo-icon">🍎</span>
      <span class="logo-text">优选每日鲜</span>
      <span class="logo-subtitle">管理后台</span>
    </div>
    
    <el-menu
      :default-active="activeMenu"
      :unique-opened="false"
      :collapse-transition="false"
      mode="vertical"
      router
      class="sidebar-menu"
    >
      <el-menu-item index="/product" class="menu-item">
        <div class="menu-icon">
          <el-icon><Goods /></el-icon>
        </div>
        <template #title>
          <span class="menu-title">商品管理</span>
        </template>
      </el-menu-item>
      
      <el-menu-item index="/dashboard" class="menu-item">
        <div class="menu-icon">
          <el-icon><DataAnalysis /></el-icon>
        </div>
        <template #title>
          <span class="menu-title">数据统计</span>
        </template>
      </el-menu-item>
      
      <el-menu-item index="/orders" class="menu-item">
        <div class="menu-icon">
          <el-icon><ShoppingCart /></el-icon>
        </div>
        <template #title>
          <span class="menu-title">订单管理</span>
        </template>
      </el-menu-item>
    </el-menu>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { Goods, DataAnalysis, ShoppingCart } from '@element-plus/icons-vue'

const route = useRoute()
const activeMenu = computed(() => {
  return route.path
})
</script>

<style scoped lang="scss">
.sidebar {
  width: 240px;
  height: 100%;
  background: var(--sidebar-bg);
  box-shadow: var(--shadow-lg);
  display: flex;
  flex-direction: column;
}

.sidebar-logo {
  padding: var(--spacing-xl) var(--spacing-lg);
  text-align: center;
  color: white;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  
  .logo-icon {
    font-size: 36px;
    display: block;
    margin-bottom: var(--spacing-sm);
    animation: bounce 2s infinite;
  }
  
  .logo-text {
    font-size: var(--text-xl);
    font-weight: 700;
    display: block;
    letter-spacing: 1px;
  }
  
  .logo-subtitle {
    font-size: var(--text-xs);
    opacity: 0.8;
    display: block;
    margin-top: 4px;
  }
}

@keyframes bounce {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-4px);
  }
}

.sidebar-menu {
  flex: 1;
  border: none;
  background: transparent;
  
  :deep(.el-menu-item) {
    height: 56px;
    line-height: 56px;
    margin: var(--spacing-sm) var(--spacing-md);
    border-radius: var(--radius-md);
    color: rgba(255, 255, 255, 0.7);
    transition: all var(--transition-base);
    
    &:hover {
      background: var(--sidebar-item-hover);
      color: white;
      
      .menu-icon {
        transform: scale(1.1);
      }
    }
    
    &.is-active {
      background: var(--sidebar-item-active);
      color: white;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      
      .menu-icon {
        animation: pulse 2s infinite;
      }
    }
  }
}

.menu-icon {
  width: 32px;
  height: 32px;
  border-radius: var(--radius-sm);
  background: rgba(255, 255, 255, 0.1);
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin-right: var(--spacing-sm);
  transition: all var(--transition-base);
  
  .el-icon {
    font-size: 18px;
  }
}

.menu-title {
  font-weight: 500;
  font-size: var(--text-base);
}

@keyframes pulse {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.8;
  }
}
</style>
