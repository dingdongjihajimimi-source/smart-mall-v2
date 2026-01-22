<template>
  <div class="cart-page">
    <NavBar title="购物车" :show-back="false" />

    <div class="page-content">
      <van-pull-refresh v-model="refreshing" @refresh="onRefresh">
        <div v-if="cartItems.length > 0">
          <van-checkbox-group v-model="checkedItems">
            <div
              v-for="item in cartItems"
              :key="item.id"
              class="cart-item"
            >
              <van-checkbox :name="item.id" />
              <van-image
                :src="item.imageUrl"
                fit="cover"
                class="item-image"
                @click="goToDetail(item.id)"
              />
              <div class="item-info" @click="goToDetail(item.id)">
                <div class="item-name text-truncate-2">{{ item.name }}</div>
                <div class="item-price">
                  <span class="price-symbol">¥</span>
                  <span class="price-value">{{ item.price }}</span>
                </div>
              </div>
              <van-stepper v-model="item.quantity" min="1" :max="99" />
            </div>
          </van-checkbox-group>
        </div>

        <van-empty v-else description="购物车是空的">
          <van-button
            round
            type="primary"
            class="empty-button"
            @click="goToHome"
          >
            去逛逛
          </van-button>
        </van-empty>
      </van-pull-refresh>
    </div>

    <!-- Bottom Bar -->
    <div v-if="cartItems.length > 0" class="cart-bottom-bar safe-area-bottom">
      <div class="bar-left">
        <van-checkbox v-model="selectAll" @change="onSelectAll">全选</van-checkbox>
        <div class="total-price">
          合计: <span class="price">¥{{ totalPrice }}</span>
        </div>
      </div>
      <van-button
        type="primary"
        :disabled="checkedItems.length === 0"
        class="checkout-button"
        @click="checkout"
      >
        结算 ({{ checkedItems.length }})
      </van-button>
    </div>

    <TabBar />
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import {
  CheckboxGroup as VanCheckboxGroup,
  Checkbox as VanCheckbox,
  Stepper as VanStepper,
  Image as VanImage,
  Button as VanButton,
  Empty as VanEmpty,
  PullRefresh as VanPullRefresh,
  showToast
} from 'vant'
import NavBar from '@/components/NavBar.vue'
import TabBar from '@/components/TabBar.vue'

interface CartItem {
  id: number
  name: string
  price: number
  imageUrl: string
  quantity: number
}

const router = useRouter()

const cartItems = ref<CartItem[]>([
  {
    id: 1,
    name: '新鲜苹果 500g',
    price: 29.9,
    imageUrl: 'https://picsum.photos/200/200?random=1',
    quantity: 2
  },
  {
    id: 2,
    name: '有机香蕉 1kg',
    price: 19.9,
    imageUrl: 'https://picsum.photos/200/200?random=2',
    quantity: 1
  },
  {
    id: 3,
    name: '新鲜牛奶 1L',
    price: 15.5,
    imageUrl: 'https://picsum.photos/200/200?random=3',
    quantity: 3
  }
])

const checkedItems = ref<number[]>([1, 2, 3])
const selectAll = ref(true)
const refreshing = ref(false)

const totalPrice = computed(() => {
  return cartItems.value
    .filter(item => checkedItems.value.includes(item.id))
    .reduce((sum, item) => sum + item.price * item.quantity, 0)
    .toFixed(2)
})

const onSelectAll = (checked: boolean) => {
  if (checked) {
    checkedItems.value = cartItems.value.map(item => item.id)
  } else {
    checkedItems.value = []
  }
}

const onRefresh = () => {
  setTimeout(() => {
    refreshing.value = false
    showToast('刷新成功')
  }, 1000)
}

const goToHome = () => {
  router.push('/')
}

const goToDetail = (id: number) => {
  router.push(`/product/${id}`)
}

const checkout = () => {
  showToast('功能开发中')
}
</script>

<style scoped>
.cart-page {
  min-height: 100vh;
  background: var(--bg-secondary);
  padding-top: 46px;
  padding-bottom: 120px;
}

.page-content {
  padding: var(--spacing-md);
}

.cart-item {
  display: flex;
  align-items: center;
  gap: var(--spacing-md);
  background: white;
  padding: var(--spacing-md);
  border-radius: var(--radius-lg);
  margin-bottom: var(--spacing-md);
  box-shadow: var(--shadow-sm);
}

.item-image {
  width: 80px;
  height: 80px;
  border-radius: var(--radius-md);
  flex-shrink: 0;
}

.item-info {
  flex: 1;
  min-width: 0;
}

.item-name {
  font-size: var(--text-base);
  font-weight: 500;
  color: var(--text-primary);
  margin-bottom: var(--spacing-sm);
}

.item-price {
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
  font-size: var(--text-xl);
  font-weight: 700;
  margin-left: 2px;
}

.cart-bottom-bar {
  position: fixed;
  bottom: 50px;
  left: 0;
  right: 0;
  background: white;
  border-top: 1px solid var(--border-color);
  box-shadow: 0 -2px 12px rgba(0, 0, 0, 0.08);
  padding: var(--spacing-md);
  display: flex;
  align-items: center;
  justify-content: space-between;
  z-index: var(--z-fixed);
}

.bar-left {
  display: flex;
  align-items: center;
  gap: var(--spacing-md);
}

.total-price {
  font-size: var(--text-base);
  color: var(--text-primary);
}

.total-price .price {
  font-size: var(--text-2xl);
  font-weight: 700;
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.checkout-button {
  height: 44px;
  padding: 0 var(--spacing-xl);
  background: var(--primary-gradient);
  border: none;
  border-radius: var(--radius-full);
  font-weight: 600;
}

.empty-button {
  margin-top: var(--spacing-lg);
  background: var(--primary-gradient);
  border: none;
  padding: 0 var(--spacing-2xl);
}
</style>
