<template>
  <div class="home-page">
    <!-- Header with gradient background -->
    <div class="home-header safe-area-top">
      <div class="header-content">
        <div class="logo">
          <span class="logo-icon">🍎</span>
          <span class="logo-text">优选每日鲜</span>
        </div>
        <div class="header-actions">
          <van-icon name="search" :size="22" @click="goToSearch" />
        </div>
      </div>
    </div>

    <!-- Banner Swiper -->
    <div class="banner-section">
      <van-swipe :autoplay="3000" indicator-color="white" class="banner-swipe">
        <van-swipe-item v-for="(banner, index) in banners" :key="index">
          <div class="banner-item" :style="{ background: banner.gradient }">
            <div class="banner-content">
              <h2 class="banner-title">{{ banner.title }}</h2>
              <p class="banner-desc">{{ banner.desc }}</p>
            </div>
          </div>
        </van-swipe-item>
      </van-swipe>
    </div>

    <!-- Categories -->
    <div class="categories-section">
      <div
        v-for="category in categories"
        :key="category.id"
        class="category-item"
        @click="goToCategory(category.name)"
      >
        <div class="category-icon" :style="{ background: category.gradient }">
          {{ category.icon }}
        </div>
        <div class="category-name">{{ category.name }}</div>
      </div>
    </div>

    <!-- Products Section -->
    <div class="products-section">
      <div class="section-header">
        <h2 class="section-title text-gradient">热门推荐</h2>
        <div class="section-more" @click="goToProducts">
          查看更多
          <van-icon name="arrow" />
        </div>
      </div>

      <van-pull-refresh v-model="refreshing" @refresh="onRefresh">
        <div v-if="loading && products.length === 0" class="products-grid">
          <div v-for="i in 4" :key="i" class="skeleton-card">
            <div class="skeleton skeleton-image"></div>
            <div class="skeleton skeleton-text"></div>
            <div class="skeleton skeleton-text short"></div>
          </div>
        </div>

        <div v-else-if="products.length > 0" class="products-grid">
          <ProductCard
            v-for="product in products"
            :key="product.id"
            :product="product"
            :show-badge="product.id % 3 === 0"
          />
        </div>

        <van-empty v-else description="暂无商品" />
      </van-pull-refresh>
    </div>

    <!-- Bottom TabBar -->
    <TabBar />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { Swipe as VanSwipe, SwipeItem as VanSwipeItem, Icon as VanIcon, PullRefresh as VanPullRefresh, Empty as VanEmpty, showToast } from 'vant'
import TabBar from '@/components/TabBar.vue'
import ProductCard from '@/components/ProductCard.vue'
import { getProductList } from '@/api/product'
import type { Product } from '@/api/product'

const router = useRouter()

const banners = [
  {
    title: '新鲜水果',
    desc: '每日精选 新鲜直达',
    gradient: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)'
  },
  {
    title: '优质蔬菜',
    desc: '绿色健康 营养丰富',
    gradient: 'linear-gradient(135deg, #f093fb 0%, #f5576c 100%)'
  },
  {
    title: '限时特惠',
    desc: '超值优惠 不容错过',
    gradient: 'linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)'
  }
]

const categories = [
  { id: 1, name: '水果', icon: '🍎', gradient: 'var(--primary-gradient)' },
  { id: 2, name: '蔬菜', icon: '🥬', gradient: 'var(--success-gradient)' },
  { id: 3, name: '肉类', icon: '🥩', gradient: 'var(--secondary-gradient)' },
  { id: 4, name: '海鲜', icon: '🦐', gradient: 'var(--accent-gradient)' },
  { id: 5, name: '乳品', icon: '🥛', gradient: 'linear-gradient(135deg, #fbc2eb 0%, #a6c1ee 100%)' },
  { id: 6, name: '零食', icon: '🍿', gradient: 'linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%)' },
  { id: 7, name: '饮料', icon: '🥤', gradient: 'linear-gradient(135deg, #a1c4fd 0%, #c2e9fb 100%)' },
  { id: 8, name: '其他', icon: '📦', gradient: 'linear-gradient(135deg, #ffd89b 0%, #19547b 100%)' }
]

const products = ref<Product[]>([])
const loading = ref(false)
const refreshing = ref(false)

const loadProducts = async () => {
  try {
    loading.value = true
    const res = await getProductList({ page: 1, size: 10 })
    // Mock data for now since backend may not have real data
    products.value = generateMockProducts()
  } catch (error) {
    console.error('Failed to load products:', error)
    // Use mock data on error
    products.value = generateMockProducts()
  } finally {
    loading.value = false
    refreshing.value = false
  }
}

const generateMockProducts = (): Product[] => {
  return Array.from({ length: 8 }, (_, i) => ({
    id: i + 1,
    name: `精选商品 ${i + 1}`,
    price: Math.floor(Math.random() * 100) + 10,
    description: '新鲜优质，产地直供，品质保证',
    imageUrl: `https://picsum.photos/300/300?random=${i}`
  }))
}

const onRefresh = () => {
  loadProducts()
}

const goToSearch = () => {
  router.push('/search')
}

const goToProducts = () => {
  router.push('/products')
}

const goToCategory = (category: string) => {
  router.push(`/products?category=${category}`)
}

onMounted(() => {
  loadProducts()
})
</script>

<style scoped>
.home-page {
  min-height: 100vh;
  padding-bottom: 60px;
  background: linear-gradient(180deg, #f9fafb 0%, #ffffff 100%);
}

.home-header {
  background: var(--primary-gradient);
  padding: var(--spacing-md);
  box-shadow: 0 2px 12px rgba(102, 126, 234, 0.15);
}

.header-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.logo {
  display: flex;
  align-items: center;
  gap: var(--spacing-sm);
  color: white;
}

.logo-icon {
  font-size: 28px;
  animation: bounce 2s infinite;
}

@keyframes bounce {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-4px);
  }
}

.logo-text {
  font-size: var(--text-xl);
  font-weight: 700;
  letter-spacing: 1px;
}

.header-actions {
  color: white;
  cursor: pointer;
  transition: transform var(--transition-fast);
}

.header-actions:active {
  transform: scale(0.9);
}

.banner-section {
  margin: var(--spacing-md);
}

.banner-swipe {
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-lg);
}

.banner-item {
  height: 160px;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--spacing-lg);
}

.banner-content {
  text-align: center;
  color: white;
}

.banner-title {
  font-size: var(--text-3xl);
  font-weight: 700;
  margin-bottom: var(--spacing-sm);
  animation: fadeInUp 0.6s;
}

.banner-desc {
  font-size: var(--text-base);
  opacity: 0.95;
  animation: fadeInUp 0.6s 0.2s both;
}

.categories-section {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: var(--spacing-md);
  padding: var(--spacing-lg) var(--spacing-md);
}

.category-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--spacing-sm);
  cursor: pointer;
  transition: transform var(--transition-base);
}

.category-item:active {
  transform: scale(0.95);
}

.category-icon {
  width: 56px;
  height: 56px;
  border-radius: var(--radius-md);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
  box-shadow: var(--shadow-md);
  transition: all var(--transition-base);
}

.category-item:hover .category-icon {
  transform: translateY(-4px);
  box-shadow: var(--shadow-lg);
}

.category-name {
  font-size: var(--text-sm);
  color: var(--text-primary);
  font-weight: 500;
}

.products-section {
  padding: var(--spacing-md);
}

.section-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: var(--spacing-lg);
}

.section-title {
  font-size: var(--text-2xl);
  font-weight: 700;
}

.section-more {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: var(--text-sm);
  color: var(--text-secondary);
  cursor: pointer;
}

.products-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: var(--spacing-md);
}

.skeleton-card {
  background: white;
  border-radius: var(--radius-lg);
  padding: var(--spacing-md);
}

.skeleton-image {
  width: 100%;
  padding-top: 100%;
  margin-bottom: var(--spacing-sm);
}

.skeleton-text {
  height: 16px;
  margin-bottom: var(--spacing-sm);
}

.skeleton-text.short {
  width: 60%;
}
</style>
