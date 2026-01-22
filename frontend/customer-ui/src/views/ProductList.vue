<template>
  <div class="product-list-page">
    <NavBar :title="pageTitle" :show-back="true">
      <template #right>
        <van-icon name="search" :size="20" @click="goToSearch" />
      </template>
    </NavBar>

    <div class="page-content">
      <!-- Tabs for categories -->
      <van-tabs v-model:active="activeTab" @change="onTabChange" sticky :offset-top="46">
        <van-tab v-for="tab in tabs" :key="tab" :title="tab" />
      </van-tabs>

      <!-- Product List -->
      <div class="products-container">
        <van-pull-refresh v-model="refreshing" @refresh="onRefresh">
          <van-list
            v-model:loading="loading"
            :finished="finished"
            finished-text="没有更多了"
            @load="onLoad"
          >
            <div v-if="products.length > 0" class="products-grid">
              <ProductCard
                v-for="product in products"
                :key="product.id"
                :product="product"
              />
            </div>

            <van-empty v-else-if="!loading" description="暂无商品" />
          </van-list>
        </van-pull-refresh>
      </div>
    </div>

    <TabBar />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { Tabs as VanTabs, Tab as VanTab, List as VanList, PullRefresh as VanPullRefresh, Empty as VanEmpty, Icon as VanIcon } from 'vant'
import NavBar from '@/components/NavBar.vue'
import TabBar from '@/components/TabBar.vue'
import ProductCard from '@/components/ProductCard.vue'
import { getProductList } from '@/api/product'
import type { Product } from '@/api/product'

const router = useRouter()
const route = useRoute()

const tabs = ['全部', '水果', '蔬菜', '肉类', '海鲜', '乳品', '零食', '饮料']
const activeTab = ref(0)
const products = ref<Product[]>([])
const loading = ref(false)
const refreshing = ref(false)
const finished = ref(false)
const page = ref(1)

const pageTitle = computed(() => {
  const category = route.query.category as string
  return category || '商品分类'
})

const onTabChange = () => {
  page.value = 1
  products.value = []
  finished.value = false
  loadProducts()
}

const loadProducts = async () => {
  try {
    loading.value = true
    const category = tabs[activeTab.value] === '全部' ? undefined : tabs[activeTab.value]
    
    // Mock data for demonstration
    const newProducts = generateMockProducts(page.value)
    
    if (page.value === 1) {
      products.value = newProducts
    } else {
      products.value = [...products.value, ...newProducts]
    }
    
    if (page.value >= 3) {
      finished.value = true
    }
  } catch (error) {
    console.error('Failed to load products:', error)
  } finally {
    loading.value = false
    refreshing.value = false
  }
}

const generateMockProducts = (pageNum: number): Product[] => {
  const start = (pageNum - 1) * 10
  return Array.from({ length: 10 }, (_, i) => ({
    id: start + i + 1,
    name: `${tabs[activeTab.value]}商品 ${start + i + 1}`,
    price: Math.floor(Math.random() * 100) + 10,
    description: '新鲜优质，产地直供，品质保证',
    imageUrl: `https://picsum.photos/300/300?random=${start + i}`
  }))
}

const onLoad = () => {
  if (!finished.value) {
    page.value++
    loadProducts()
  }
}

const onRefresh = () => {
  page.value = 1
  finished.value = false
  loadProducts()
}

const goToSearch = () => {
  router.push('/search')
}

onMounted(() => {
  const category = route.query.category as string
  if (category) {
    const index = tabs.indexOf(category)
    if (index !== -1) {
      activeTab.value = index
    }
  }
  loadProducts()
})
</script>

<style scoped>
.product-list-page {
  min-height: 100vh;
  background: var(--bg-secondary);
  padding-bottom: 60px;
}

.page-content {
  padding-top: 46px;
}

.products-container {
  padding: var(--spacing-md);
}

.products-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: var(--spacing-md);
}
</style>
