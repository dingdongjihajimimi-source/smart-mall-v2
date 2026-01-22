<template>
  <div class="search-page">
    <div class="search-header safe-area-top">
      <div class="search-bar">
        <van-icon name="arrow-left" @click="goBack" />
        <van-search
          v-model="searchKeyword"
          placeholder="搜索商品"
          shape="round"
          autofocus
          @search="onSearch"
        />
      </div>
    </div>

    <div class="page-content">
      <!-- Search History -->
      <div v-if="!searchKeyword && searchHistory.length > 0" class="search-history">
        <div class="section-header">
          <h3 class="section-title">搜索历史</h3>
          <van-icon name="delete-o" @click="clearHistory" />
        </div>
        <div class="history-tags">
          <div
            v-for="(item, index) in searchHistory"
            :key="index"
            class="history-tag"
            @click="searchKeyword = item"
          >
            {{ item }}
          </div>
        </div>
      </div>

      <!-- Hot Keywords -->
      <div v-if="!searchKeyword" class="hot-keywords">
        <div class="section-header">
          <h3 class="section-title">热门搜索</h3>
        </div>
        <div class="keyword-tags">
          <div
            v-for="(keyword, index) in hotKeywords"
            :key="index"
            class="keyword-tag"
            :class="{ hot: index < 3 }"
            @click="searchKeyword = keyword"
          >
            <span class="tag-rank">{{ index + 1 }}</span>
            {{ keyword }}
          </div>
        </div>
      </div>

      <!-- Search Results -->
      <div v-if="searchKeyword && hasSearched" class="search-results">
        <div v-if="searchResults.length > 0" class="results-grid">
          <ProductCard
            v-for="product in searchResults"
            :key="product.id"
            :product="product"
          />
        </div>
        <van-empty v-else description="未找到相关商品" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { Search as VanSearch, Icon as VanIcon, Empty as VanEmpty, showToast } from 'vant'
import ProductCard from '@/components/ProductCard.vue'
import { searchProducts } from '@/api/product'
import type { Product } from '@/api/product'

const router = useRouter()

const searchKeyword = ref('')
const searchHistory = ref<string[]>(['苹果', '香蕉', '牛奶'])
const hotKeywords = ['新鲜水果', '有机蔬菜', '海鲜', '牛奶', '零食', '饮料', '肉类', '面包']
const searchResults = ref<Product[]>([])
const hasSearched = ref(false)

const onSearch = async () => {
  if (!searchKeyword.value.trim()) {
    return
  }

  try {
    hasSearched.value = true
    
    // Add to history
    if (!searchHistory.value.includes(searchKeyword.value)) {
      searchHistory.value.unshift(searchKeyword.value)
      if (searchHistory.value.length > 10) {
        searchHistory.value = searchHistory.value.slice(0, 10)
      }
    }

    // Mock search results
    searchResults.value = generateMockResults()
  } catch (error) {
    console.error('Search failed:', error)
    searchResults.value = generateMockResults()
  }
}

const generateMockResults = (): Product[] => {
  const count = Math.floor(Math.random() * 8) + 2
  return Array.from({ length: count }, (_, i) => ({
    id: i + 1,
    name: `${searchKeyword.value}相关商品 ${i + 1}`,
    price: Math.floor(Math.random() * 100) + 10,
    description: '新鲜优质，产地直供',
    imageUrl: `https://picsum.photos/300/300?random=${Date.now() + i}`
  }))
}

const clearHistory = () => {
  searchHistory.value = []
  showToast('已清空历史记录')
}

const goBack = () => {
  router.back()
}

watch(searchKeyword, (newVal) => {
  if (!newVal) {
    hasSearched.value = false
    searchResults.value = []
  }
})
</script>

<style scoped>
.search-page {
  min-height: 100vh;
  background: var(--bg-secondary);
}

.search-header {
  background: white;
  padding: var(--spacing-md);
  box-shadow: var(--shadow-sm);
  position: sticky;
  top: 0;
  z-index: var(--z-sticky);
}

.search-bar {
  display: flex;
  align-items: center;
  gap: var(--spacing-sm);
}

.search-bar :deep(.van-icon) {
  font-size: 20px;
  color: var(--text-primary);
  cursor: pointer;
}

.search-bar :deep(.van-search) {
  flex: 1;
  padding: 0;
  background: transparent;
}

.search-bar :deep(.van-search__content) {
  background: var(--bg-secondary);
}

.page-content {
  padding: var(--spacing-md);
}

.section-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: var(--spacing-md);
}

.section-title {
  font-size: var(--text-lg);
  font-weight: 600;
  color: var(--text-primary);
}

.section-header :deep(.van-icon) {
  color: var(--text-secondary);
  cursor: pointer;
}

.search-history,
.hot-keywords {
  margin-bottom: var(--spacing-xl);
}

.history-tags,
.keyword-tags {
  display: flex;
  flex-wrap: wrap;
  gap: var(--spacing-sm);
}

.history-tag,
.keyword-tag {
  padding: var(--spacing-sm) var(--spacing-md);
  background: white;
  border-radius: var(--radius-full);
  font-size: var(--text-sm);
  color: var(--text-primary);
  cursor: pointer;
  transition: all var(--transition-base);
  box-shadow: var(--shadow-sm);
}

.history-tag:active,
.keyword-tag:active {
  transform: scale(0.95);
  background: var(--bg-secondary);
}

.keyword-tag {
  display: flex;
  align-items: center;
  gap: 4px;
}

.keyword-tag.hot {
  background: var(--primary-gradient);
  color: white;
}

.tag-rank {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 18px;
  height: 18px;
  background: rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  font-size: var(--text-xs);
  font-weight: 600;
}

.keyword-tag.hot .tag-rank {
  background: rgba(255, 255, 255, 0.4);
}

.results-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: var(--spacing-md);
}
</style>
