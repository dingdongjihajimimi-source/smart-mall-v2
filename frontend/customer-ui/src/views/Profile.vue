<template>
  <div class="profile-page">
    <div class="profile-header safe-area-top">
      <div class="header-bg"></div>
      <div class="profile-info">
        <div class="avatar">
          <van-icon name="user-o" :size="48" />
        </div>
        <div class="user-info">
          <h2 class="username">游客用户</h2>
          <p class="user-desc">欢迎来到优选每日鲜</p>
        </div>
        <van-icon name="arrow" class="arrow-icon" />
      </div>
    </div>

    <div class="page-content">
      <!-- Order Stats -->
      <div class="order-stats glass-card">
        <h3 class="section-title">我的订单</h3>
        <div class="stats-grid">
          <div class="stat-item" @click="goToOrders('待付款')">
            <van-icon name="pending-payment" :size="24" />
            <span class="stat-label">待付款</span>
            <span v-if="orderCounts.pending > 0" class="stat-badge">{{ orderCounts.pending }}</span>
          </div>
          <div class="stat-item" @click="goToOrders('待发货')">
            <van-icon name="tosend" :size="24" />
            <span class="stat-label">待发货</span>
            <span v-if="orderCounts.shipping > 0" class="stat-badge">{{ orderCounts.shipping }}</span>
          </div>
          <div class="stat-item" @click="goToOrders('待收货')">
            <van-icon name="logistics" :size="24" />
            <span class="stat-label">待收货</span>
            <span v-if="orderCounts.receiving > 0" class="stat-badge">{{ orderCounts.receiving }}</span>
          </div>
          <div class="stat-item" @click="goToOrders('已完成')">
            <van-icon name="completed" :size="24" />
            <span class="stat-label">已完成</span>
          </div>
        </div>
      </div>

      <!-- Menu List -->
      <div class="menu-section">
        <van-cell-group :border="false" class="menu-group">
          <van-cell
            v-for="item in menuItems"
            :key="item.title"
            :title="item.title"
            :icon="item.icon"
            is-link
            @click="handleMenuClick(item)"
          >
            <template #icon>
              <div class="menu-icon" :style="{ background: item.gradient }">
                <van-icon :name="item.icon" :size="20" />
              </div>
            </template>
          </van-cell>
        </van-cell-group>
      </div>
    </div>

    <TabBar />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { Icon as VanIcon, Cell as VanCell, CellGroup as VanCellGroup, showToast } from 'vant'
import TabBar from '@/components/TabBar.vue'

const router = useRouter()

const orderCounts = ref({
  pending: 2,
  shipping: 1,
  receiving: 0,
  completed: 5
})

const menuItems = [
  {
    title: '我的收藏',
    icon: 'star-o',
    gradient: 'var(--primary-gradient)'
  },
  {
    title: '收货地址',
    icon: 'location-o',
    gradient: 'var(--accent-gradient)'
  },
  {
    title: '优惠券',
    icon: 'coupon-o',
    gradient: 'var(--secondary-gradient)'
  },
  {
    title: '客服中心',
    icon: 'service-o',
    gradient: 'var(--success-gradient)'
  },
  {
    title: '设置',
    icon: 'setting-o',
    gradient: 'linear-gradient(135deg, #fbc2eb 0%, #a6c1ee 100%)'
  }
]

const goToOrders = (status: string) => {
  showToast(`查看${status}订单`)
}

const handleMenuClick = (item: any) => {
  showToast(`${item.title}功能开发中`)
}
</script>

<style scoped>
.profile-page {
  min-height: 100vh;
  background: var(--bg-secondary);
  padding-bottom: 60px;
}

.profile-header {
  position: relative;
  padding: var(--spacing-xl) var(--spacing-md) var(--spacing-lg);
  overflow: hidden;
}

.header-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 200px;
  background: var(--primary-gradient);
  border-radius: 0 0 24px 24px;
}

.profile-info {
  position: relative;
  display: flex;
  align-items: center;
  gap: var(--spacing-md);
  padding: var(--spacing-lg);
  background: var(--glass-bg);
  backdrop-filter: blur(10px);
  -webkit-backdrop-filter: blur(10px);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-lg);
  cursor: pointer;
  transition: transform var(--transition-base);
}

.profile-info:active {
  transform: scale(0.98);
}

.avatar {
  width: 64px;
  height: 64px;
  border-radius: 50%;
  background: white;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--primary-color);
  box-shadow: var(--shadow-md);
}

.user-info {
  flex: 1;
}

.username {
  font-size: var(--text-xl);
  font-weight: 700;
  color: var(--text-primary);
  margin-bottom: 4px;
}

.user-desc {
  font-size: var(--text-sm);
  color: var(--text-secondary);
}

.arrow-icon {
  color: var(--text-secondary);
}

.page-content {
  padding: var(--spacing-md);
}

.order-stats {
  padding: var(--spacing-lg);
  margin-bottom: var(--spacing-md);
  animation: fadeInUp 0.4s;
}

.section-title {
  font-size: var(--text-lg);
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: var(--spacing-md);
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: var(--spacing-md);
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--spacing-sm);
  cursor: pointer;
  transition: transform var(--transition-base);
  position: relative;
}

.stat-item:active {
  transform: scale(0.95);
}

.stat-item :deep(.van-icon) {
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-label {
  font-size: var(--text-sm);
  color: var(--text-secondary);
}

.stat-badge {
  position: absolute;
  top: -4px;
  right: 8px;
  min-width: 18px;
  height: 18px;
  padding: 0 4px;
  background: var(--danger-color);
  color: white;
  font-size: var(--text-xs);
  border-radius: var(--radius-full);
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
}

.menu-section {
  animation: fadeInUp 0.4s 0.1s both;
}

.menu-group {
  background: transparent;
}

.menu-group :deep(.van-cell) {
  background: white;
  border-radius: var(--radius-lg);
  margin-bottom: var(--spacing-sm);
  padding: var(--spacing-md);
  box-shadow: var(--shadow-sm);
  transition: all var(--transition-base);
}

.menu-group :deep(.van-cell:active) {
  transform: scale(0.98);
  box-shadow: var(--shadow-md);
}

.menu-icon {
  width: 40px;
  height: 40px;
  border-radius: var(--radius-md);
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  margin-right: var(--spacing-md);
}

.menu-group :deep(.van-cell__title) {
  font-weight: 500;
  color: var(--text-primary);
}
</style>
