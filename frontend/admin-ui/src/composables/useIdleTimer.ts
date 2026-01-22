/**
 * 闲置计时器 Composable
 * 用于检测用户在页面上的闲置时间
 */
import { ref, onMounted, onUnmounted } from 'vue'

export function useIdleTimer(idleTime: number = 30000) {
    const isIdle = ref(false)
    let idleTimer: number | null = null

    const resetTimer = () => {
        isIdle.value = false
        if (idleTimer) {
            clearTimeout(idleTimer)
        }
        idleTimer = window.setTimeout(() => {
            isIdle.value = true
        }, idleTime)
    }

    const events = ['mousedown', 'mousemove', 'keypress', 'scroll', 'touchstart', 'click']

    onMounted(() => {
        events.forEach(event => {
            document.addEventListener(event, resetTimer, true)
        })
        resetTimer()
    })

    onUnmounted(() => {
        events.forEach(event => {
            document.removeEventListener(event, resetTimer, true)
        })
        if (idleTimer) {
            clearTimeout(idleTimer)
        }
    })

    const clearIdle = () => {
        isIdle.value = false
        resetTimer()
    }

    return {
        isIdle,
        clearIdle
    }
}
