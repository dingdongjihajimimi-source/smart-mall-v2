<template>
  <div class="product-card">
    <div class="product-image">
      <el-image
        :src="product.imageUrl || placeholderImage"
        fit="cover"
        class="image"
      >
        <template #error>
          <div class="image-error">
            <el-icon><Picture /></el-icon>
          </div>
        </template>
      </el-image>
      <div class="product-status" :class="product.status === 1 ? 'online' : 'offline'">
        {{ product.status === 1 ? '上架' : '下架' }}
      </div>
    </div>
    
    <div class="product-info">
      <h3 class="product-name">{{ product.name }}</h3>
      <p class="product-desc">{{ product.description || '暂无描述' }}</p>
      
      <div class="product-meta">
        <div class="product-price">
          <span class="price-symbol">¥</span>
          <span class="price-value">{{ product.price }}</span>
        </div>
        <div class="product-stock">
          <el-icon><Box /></el-icon>
          库存: {{ product.stock }}
        </div>
      </div>
      
      <div class="product-actions">
        <el-button size="small" type="primary" @click="$emit('edit', product)">
          <el-icon><Edit /></el-icon>
          编辑
        </el-button>
        <el-button 
          v-if="product.status !== 1" 
          size="small" 
          type="success" 
          @click="$emit('status', product, 1)"
        >
          <el-icon><Upload /></el-icon>
          上架
        </el-button>
        <el-button 
          v-else 
          size="small" 
          @click="$emit('status', product, 0)"
        >
          <el-icon><Download /></el-icon>
          下架
        </el-button>
        <el-button size="small" type="danger" @click="$emit('delete', product)">
          <el-icon><Delete /></el-icon>
          删除
        </el-button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { Picture, Box, Edit, Upload, Download, Delete } from '@element-plus/icons-vue'
import type { Product } from '@/api/product'

interface Props {
  product: Product
}

defineProps<Props>()

defineEmits<{
  edit: [product: Product]
  status: [product: Product, status: number]
  delete: [product: Product]
}>()

const placeholderImage = 'https://via.placeholder.com/300x300?text=Product'
</script>

<style scoped lang="scss">
.product-card {
  background: white;
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
  transition: all var(--transition-base);
  
  &:hover {
    box-shadow: var(--shadow-lg);
    transform: translateY(-4px);
  }
}

.product-image {
  position: relative;
  width: 100%;
  height: 220px;
  background: var(--bg-secondary);
  
  .image {
    width: 100%;
    height: 100%;
  }
  
  .image-error {
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 48px;
    color: var(--text-light);
  }
}

.product-status {
  position: absolute;
  top: var(--spacing-sm);
  right: var(--spacing-sm);
  padding: 4px var(--spacing-md);
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: 600;
  backdrop-filter: blur(10px);
  
  &.online {
    background: rgba(67, 233, 123, 0.9);
    color: white;
  }
  
  &.offline {
    background: rgba(107, 114, 128, 0.9);
    color: white;
  }
}

.product-info {
  padding: var(--spacing-lg);
}

.product-name {
  font-size: var(--text-lg);
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: var(--spacing-sm);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-desc {
  font-size: var(--text-sm);
  color: var(--text-secondary);
  margin-bottom: var(--spacing-md);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-meta {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: var(--spacing-lg);
  padding: var(--spacing-md);
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
  border-radius: var(--radius-md);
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

.product-stock {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: var(--text-sm);
  color: var(--text-secondary);
}

.product-actions {
  display: flex;
  gap: var(--spacing-sm);
  flex-wrap: wrap;
}
</style>
