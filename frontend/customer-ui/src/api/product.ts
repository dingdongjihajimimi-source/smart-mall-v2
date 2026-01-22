import request from '@/utils/request'

export interface Product {
    id: number
    name: string
    price: number
    description: string
    imageUrl: string
    category?: string
    stock?: number
}

export interface ProductListParams {
    page?: number
    size?: number
    category?: string
}

/**
 * 获取商品列表
 */
export function getProductList(params: ProductListParams = {}) {
    return request({
        url: '/customer-service/product/list',
        method: 'get',
        params: {
            page: params.page || 1,
            size: params.size || 10,
            ...params
        }
    })
}

/**
 * 获取商品详情
 */
export function getProductDetail(id: number) {
    return request({
        url: `/customer-service/product/${id}`,
        method: 'get'
    })
}

/**
 * 搜索商品
 */
export function searchProducts(keyword: string) {
    return request({
        url: '/customer-service/product/search',
        method: 'get',
        params: { keyword }
    })
}
