import { createRouter, createWebHistory } from 'vue-router'
import Layout from '../layout/Layout.vue'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/auth/Login.vue'),
    meta: { public: true }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/auth/Register.vue'),
    meta: { public: true }
  },
  {
    path: '/',
    component: Layout,
    children: [
      {
        path: '',
        name: 'Dashboard',
        component: () => import('../views/home/Home.vue'),
        meta: { title: '仪表盘' }
      },
      // 商品管理
      {
        path: 'product/list',
        name: 'ProductList',
        component: () => import('../views/product/index.vue'),
        meta: { title: '商品列表' }
      },
      {
        path: 'product/category',
        name: 'ProductCategory',
        component: () => import('../views/product/category.vue'),
        meta: { title: '商品分类' }
      },
      // 订单管理
      {
        path: 'order/list',
        name: 'OrderList',
        component: () => import('../views/order/index.vue'),
        meta: { title: '订单列表' }
      },
      // 营销管理
      {
        path: 'coupon/list',
        name: 'CouponList',
        component: () => import('../views/coupon/index.vue'),
        meta: { title: '优惠券管理' }
      },
      // 用户管理
      {
        path: 'user/list',
        name: 'UserList',
        component: () => import('../views/user/index.vue'),
        meta: { title: '用户列表' }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// Global Route Guard
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  if (!to.meta.public && !token) {
    next('/login')
  } else {
    next()
  }
})

export default router
