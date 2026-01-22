import axios from 'axios'
import type { AxiosInstance, AxiosRequestConfig, AxiosResponse } from 'axios'
import { showToast } from 'vant'

const request: AxiosInstance = axios.create({
    baseURL: '/api',
    timeout: 15000
})

// Request interceptor
request.interceptors.request.use(
    (config) => {
        // Add token if exists
        const token = localStorage.getItem('token')
        if (token) {
            config.headers.Authorization = `Bearer ${token}`
        }
        return config
    },
    (error) => {
        console.error('Request error:', error)
        return Promise.reject(error)
    }
)

// Response interceptor
request.interceptors.response.use(
    (response: AxiosResponse) => {
        const { data } = response

        // Handle common response structure
        if (data.code === 200 || data.code === 0) {
            return data
        }

        // Handle errors
        showToast({
            message: data.message || '请求失败',
            position: 'top'
        })

        return Promise.reject(new Error(data.message || 'Error'))
    },
    (error) => {
        console.error('Response error:', error)

        let message = '网络错误，请稍后重试'

        if (error.response) {
            switch (error.response.status) {
                case 401:
                    message = '未授权，请登录'
                    // Redirect to login page
                    break
                case 403:
                    message = '拒绝访问'
                    break
                case 404:
                    message = '请求地址不存在'
                    break
                case 500:
                    message = '服务器错误'
                    break
                default:
                    message = error.response.data?.message || message
            }
        }

        showToast({
            message,
            position: 'top'
        })

        return Promise.reject(error)
    }
)

export default request
