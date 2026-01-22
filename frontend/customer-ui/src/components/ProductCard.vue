<template>
  <div class="product-card" @click="handleClick">
    <div class="product-image">
      <van-image
        :src="product.imageUrl || placeholderImage"
        fit="cover"
        lazy-load
      >
        <template #loading>
          <div class="image-loading skeleton"></div>
        </template>
        <template #error>
          <div class="image-error">
            <van-icon name="photo-o" :size="32" />
          </div>
        </template>
      </van-image>
      <div v-if="showBadge" class="product-badge">热卖</div>
    </div>
    <div class="product-info">
      <div class="product-name text-truncate-2">{{ product.name }}</div>
      <div class="product-desc text-truncate">{{ product.description }}</div>
      <div class="product-footer">
        <div class="product-price">
          <span class="price-symbol">¥</span>
          <span class="price-value">{{ product.price }}</span>
        </div>
        <div class="product-action" @click.stop="handleAddCart">
          <van-icon name="plus" :size="16" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Image as VanImage, Icon as VanIcon, showToast } from 'vant'
import { useRouter } from 'vue-router'
import type { Product } from '@/api/product'

interface Props {
  product: Product
  showBadge?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  showBadge: false
})

const router = useRouter()

const placeholderImage = 'https://via.placeholder.com/300x300?text=Product'

const handleClick = () => {
  router.push(`/product/${props.product.id}`)
}

const handleAddCart = () => {
  showToast({
    message: '已添加到购物车',
    icon: 'success'
  })
}
</script>

<style scoped>
.product-card {
  background: white;
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
  transition: all var(--transition-base);
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-lg);
}

.product-card:active {
  transform: translateY(-2px);
}

.product-image {
  position: relative;
  width: 100%;
  padding-top: 100%;
  overflow: hidden;
  background: var(--bg-secondary);
}

.product-image :deep(.van-image) {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.image-loading,
.image-error {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--text-light);
}

.product-badge {
  position: absolute;
  top: var(--spacing-sm);
  left: var(--spacing-sm);
  background: var(--secondary-gradient);
  color: white;
  padding: 2px var(--spacing-sm);
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: 600;
  box-shadow: var(--shadow-sm);
}

.product-info {
  padding: var(--spacing-md);
}

.product-name {
  font-size: var(--text-base);
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: var(--spacing-xs);
  min-height: 2.4em;
  line-height: 1.2;
}

.product-desc {
  font-size: var(--text-sm);
  color: var(--text-secondary);
  margin-bottom: var(--spacing-sm);
}

.product-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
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
  font-size: var(--text-sm);
  font-weight: 600;
}

.price-value {
  font-size: var(--text-2xl);
  font-weight: 700;
  margin-left: 2px;
}

.product-action {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: var(--primary-gradient);
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  box-shadow: var(--shadow-md);
  transition: all var(--transition-fast);
}

.product-action:hover {
  transform: scale(1.1);
  box-shadow: var(--shadow-lg);
}

.product-action:active {
  transform: scale(0.95);
}
</style>
