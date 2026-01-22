<template>
  <div class="product-detail-page">
    <NavBar title="商品详情" :show-back="true" />

    <div class="page-content">
      <!-- Image Gallery -->
      <div class="product-gallery">
        <van-swipe :autoplay="3000" indicator-color="white">
          <van-swipe-item v-for="(image, index) in images" :key="index">
            <van-image :src="image" fit="cover" />
          </van-swipe-item>
        </van-swipe>
      </div>

      <!-- Product Info Card -->
      <div class="product-info-card glass-card">
        <div class="product-price-section">
          <div class="product-price">
            <span class="price-symbol">¥</span>
            <span class="price-value">{{ product?.price || 0 }}</span>
          </div>
          <div class="product-tag">热卖</div>
        </div>
        
        <h1 class="product-name">{{ product?.name || '加载中...' }}</h1>
        <p class="product-desc">{{ product?.description || '' }}</p>
        
        <div class="product-meta">
          <div class="meta-item">
            <van-icon name="shop-o" />
            <span>官方自营</span>
          </div>
          <div class="meta-item">
            <van-icon name="passed" />
            <span>品质保证</span>
          </div>
          <div class="meta-item">
            <van-icon name="logistics" />
            <span>快速配送</span>
          </div>
        </div>
      </div>

      <!-- Product Details -->
      <div class="detail-section glass-card">
        <h2 class="section-title">商品详情</h2>
        <div class="detail-content">
          <p>这是一款优质的商品，产地直供，新鲜直达您的餐桌。</p>
          <p>我们严格把控每一个环节，确保您能享受到最新鲜、最优质的产品。</p>
          <div class="detail-images">
            <van-image
              v-for="(img, idx) in detailImages"
              :key="idx"
              :src="img"
              fit="cover"
            />
          </div>
        </div>
      </div>

      <!-- Spacer for bottom bar -->
      <div style="height: 70px;"></div>
    </div>

    <!-- Bottom Action Bar -->
    <div class="bottom-bar safe-area-bottom">
      <div class="bar-left">
        <div class="action-item" @click="goToHome">
          <van-icon name="wap-home-o" :size="22" />
          <span>首页</span>
        </div>
        <div class="action-item" @click="addToFavorites">
          <van-icon name="star-o" :size="22" />
          <span>收藏</span>
        </div>
        <div class="action-item" @click="goToCart">
          <van-icon name="shopping-cart-o" :size="22" />
          <span>购物车</span>
        </div>
      </div>
      <div class="bar-right">
        <button class="btn-cart" @click="addToCart">
          <van-icon name="cart-o" :size="18" />
          加入购物车
        </button>
        <button class="btn-buy" @click="buyNow">立即购买</button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { Swipe as VanSwipe, SwipeItem as VanSwipeItem, Image as VanImage, Icon as VanIcon, showToast } from 'vant'
import NavBar from '@/components/NavBar.vue'
import { getProductDetail } from '@/api/product'
import type { Product } from '@/api/product'

const router = useRouter()
const route = useRoute()

const product = ref<Product | null>(null)
const images = ref<string[]>([])
const detailImages = ref<string[]>([])

const loadProduct = async () => {
  try {
    const id = Number(route.params.id)
    // Mock data for demonstration
    product.value = {
      id,
      name: `精选商品 ${id}`,
      price: Math.floor(Math.random() * 100) + 10,
      description: '新鲜优质，产地直供，品质保证。严格把控每一个环节，确保您能享受到最新鲜、最优质的产品。',
      imageUrl: `https://picsum.photos/800/800?random=${id}`
    }
    
    images.value = Array.from({ length: 3 }, (_, i) => 
      `https://picsum.photos/800/800?random=${id * 10 + i}`
    )
    
    detailImages.value = Array.from({ length: 2 }, (_, i) => 
      `https://picsum.photos/600/400?random=${id * 20 + i}`
    )
  } catch (error) {
    console.error('Failed to load product:', error)
    showToast('加载失败')
  }
}

const goToHome = () => {
  router.push('/')
}

const goToCart = () => {
  router.push('/cart')
}

const addToFavorites = () => {
  showToast({
    message: '已添加到收藏',
    icon: 'success'
  })
}

const addToCart = () => {
  showToast({
    message: '已添加到购物车',
    icon: 'success'
  })
}

const buyNow = () => {
  showToast('功能开发中')
}

onMounted(() => {
  loadProduct()
})
</script>

<style scoped>
.product-detail-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #f9fafb 0%, #ffffff 100%);
  padding-top: 46px;
}

.page-content {
  padding-bottom: 20px;
}

.product-gallery {
  width: 100%;
  height: 375px;
  background: white;
}

.product-gallery :deep(.van-swipe) {
  height: 100%;
}

.product-gallery :deep(.van-image) {
  width: 100%;
  height: 100%;
}

.product-info-card {
  margin: var(--spacing-md);
  padding: var(--spacing-lg);
  animation: fadeInUp 0.4s;
}

.product-price-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: var(--spacing-md);
}

.product-price {
  display: flex;
  align-items: baseline;
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.price-symbol {
  font-size: var(--text-lg);
  font-weight: 600;
}

.price-value {
  font-size: var(--text-4xl);
  font-weight: 700;
  margin-left: 4px;
}

.product-tag {
  background: var(--secondary-gradient);
  color: white;
  padding: 4px var(--spacing-md);
  border-radius: var(--radius-full);
  font-size: var(--text-sm);
  font-weight: 600;
}

.product-name {
  font-size: var(--text-2xl);
  font-weight: 700;
  color: var(--text-primary);
  margin-bottom: var(--spacing-sm);
  line-height: 1.4;
}

.product-desc {
  font-size: var(--text-base);
  color: var(--text-secondary);
  line-height: 1.6;
  margin-bottom: var(--spacing-lg);
}

.product-meta {
  display: flex;
  gap: var(--spacing-lg);
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: var(--text-sm);
  color: var(--text-secondary);
}

.meta-item :deep(.van-icon) {
  color: var(--primary-color);
}

.detail-section {
  margin: 0 var(--spacing-md) var(--spacing-md);
  padding: var(--spacing-lg);
  animation: fadeInUp 0.4s 0.1s both;
}

.section-title {
  font-size: var(--text-xl);
  font-weight: 700;
  margin-bottom: var(--spacing-md);
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.detail-content p {
  font-size: var(--text-base);
  color: var(--text-secondary);
  line-height: 1.8;
  margin-bottom: var(--spacing-sm);
}

.detail-images {
  margin-top: var(--spacing-lg);
  display: flex;
  flex-direction: column;
  gap: var(--spacing-md);
}

.detail-images :deep(.van-image) {
  width: 100%;
  border-radius: var(--radius-md);
}

.bottom-bar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  background: white;
  border-top: 1px solid var(--border-color);
  box-shadow: 0 -2px 12px rgba(0, 0, 0, 0.08);
  padding: var(--spacing-md);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--spacing-md);
  z-index: var(--z-fixed);
}

.bar-left {
  display: flex;
  gap: var(--spacing-lg);
}

.action-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
  cursor: pointer;
  color: var(--text-secondary);
  font-size: var(--text-xs);
  transition: all var(--transition-fast);
}

.action-item:active {
  transform: scale(0.9);
  color: var(--primary-color);
}

.bar-right {
  display: flex;
  gap: var(--spacing-sm);
  flex: 1;
}

.btn-cart,
.btn-buy {
  flex: 1;
  height: 44px;
  border-radius: var(--radius-full);
  font-size: var(--text-base);
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
  transition: all var(--transition-base);
  cursor: pointer;
}

.btn-cart {
  background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
  color: #8b4513;
}

.btn-buy {
  background: var(--primary-gradient);
  color: white;
  box-shadow: var(--shadow-md);
}

.btn-cart:active,
.btn-buy:active {
  transform: scale(0.98);
}
</style>
