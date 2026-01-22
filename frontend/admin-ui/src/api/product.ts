import request from '@/utils/request'

export interface Product {
  id?: number
  name: string
  price: number
  stock: number
  description: string
  status: number
  categoryName?: string
  imageUrl?: string
}

export function getProductList(params: any) {
  return request({
    url: '/product/list',
    method: 'get',
    params
  })
}

export function createProduct(data: Product) {
  return request({
    url: '/product',
    method: 'post',
    data
  })
}

export function updateProduct(id: number, data: Product) {
  return request({
    url: `/product/${id}`,
    method: 'put',
    data
  })
}

export function deleteProduct(id: number) {
  return request({
    url: `/product/${id}`,
    method: 'delete'
  })
}

export function updateProductStatus(id: number, status: number) {
  return request({
    url: `/product/${id}/status`,
    method: 'put',
    params: { status }
  })
}
