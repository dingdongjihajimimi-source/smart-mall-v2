<template>
  <Transition name="fireworks-fade">
    <div v-if="show" class="fireworks-container" @click="handleClick">
      <canvas ref="canvas" class="fireworks-canvas"></canvas>
      
      <!-- 庆祝文字 -->
      <div class="celebration-text">
        <div class="main-text">🎉 发现隐藏彩蛋！🎉</div>
        <div class="sub-text">点击任意位置返回</div>
        <div class="emoji-rain">
          <span v-for="i in 20" :key="i" class="emoji" :style="getEmojiStyle(i)">
            {{ getRandomEmoji() }}
          </span>
        </div>
      </div>
    </div>
  </Transition>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted, watch } from 'vue'

const props = defineProps<{
  show: boolean
}>()

const emit = defineEmits<{
  close: []
}>()

const canvas = ref<HTMLCanvasElement | null>(null)
let ctx: CanvasRenderingContext2D | null = null
let animationId: number | null = null
let particles: Particle[] = []

const emojis = ['🎊', '🎉', '✨', '🌟', '💫', '⭐', '🎆', '🎇', '🌈', '💝', '🎁', '🍎', '🍓', '🥑']

class Particle {
  x: number
  y: number
  vx: number
  vy: number
  gravity: number
  alpha: number
  color: string
  size: number
  life: number
  maxLife: number

  constructor(x: number, y: number, color: string) {
    this.x = x
    this.y = y
    const angle = Math.random() * Math.PI * 2
    const speed = Math.random() * 6 + 2
    this.vx = Math.cos(angle) * speed
    this.vy = Math.sin(angle) * speed
    this.gravity = 0.15
    this.alpha = 1
    this.color = color
    this.size = Math.random() * 3 + 2
    this.maxLife = Math.random() * 60 + 60
    this.life = this.maxLife
  }

  update() {
    this.vx *= 0.98
    this.vy += this.gravity
    this.x += this.vx
    this.y += this.vy
    this.life--
    this.alpha = this.life / this.maxLife
  }

  draw(ctx: CanvasRenderingContext2D) {
    ctx.save()
    ctx.globalAlpha = this.alpha
    ctx.fillStyle = this.color
    ctx.beginPath()
    ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2)
    ctx.fill()
    
    // 添加光晕
    const gradient = ctx.createRadialGradient(this.x, this.y, 0, this.x, this.y, this.size * 2)
    gradient.addColorStop(0, this.color)
    gradient.addColorStop(1, 'transparent')
    ctx.fillStyle = gradient
    ctx.beginPath()
    ctx.arc(this.x, this.y, this.size * 2, 0, Math.PI * 2)
    ctx.fill()
    ctx.restore()
  }

  isDead() {
    return this.life <= 0
  }
}

const colors = [
  '#667eea', '#764ba2', // 紫色
  '#f093fb', '#f5576c', // 粉色
  '#4facfe', '#00f2fe', // 蓝色
  '#43e97b', '#38f9d7', // 绿色
  '#fa709a', '#fee140', // 橙黄
  '#30cfd0', '#330867', // 青紫
  '#a8edea', '#fed6e3', // 淡彩
]

const createFirework = (x?: number, y?: number) => {
  if (!canvas.value) return
  
  const startX = x ?? Math.random() * canvas.value.width
  const startY = y ?? canvas.value.height
  const targetX = x ?? Math.random() * canvas.value.width
  const targetY = y ?? Math.random() * canvas.value.height * 0.4
  
  // 发射火箭
  const rocket = {
    x: startX,
    y: startY,
    vx: (targetX - startX) * 0.02,
    vy: (targetY - startY) * 0.02,
    exploded: false
  }
  
  const rocketInterval = setInterval(() => {
    if (!ctx || !canvas.value) return
    
    rocket.x += rocket.vx
    rocket.y += rocket.vy
    
    // 绘制火箭轨迹
    ctx.save()
    ctx.fillStyle = '#ffffff'
    ctx.globalAlpha = 0.8
    ctx.beginPath()
    ctx.arc(rocket.x, rocket.y, 3, 0, Math.PI * 2)
    ctx.fill()
    ctx.restore()
    
    // 到达目标高度时爆炸
    if (rocket.y <= targetY && !rocket.exploded) {
      rocket.exploded = true
      clearInterval(rocketInterval)
      
      // 创建爆炸粒子
      const color = colors[Math.floor(Math.random() * colors.length)]
      const particleCount = Math.random() * 50 + 100
      
      for (let i = 0; i < particleCount; i++) {
        particles.push(new Particle(rocket.x, rocket.y, color))
      }
    }
  }, 16)
}

const animate = () => {
  if (!ctx || !canvas.value) return
  
  // 半透明黑色覆盖，产生拖尾效果
  ctx.fillStyle = 'rgba(10, 10, 30, 0.15)'
  ctx.fillRect(0, 0, canvas.value.width, canvas.value.height)
  
  // 更新和绘制粒子
  particles = particles.filter(p => {
    p.update()
    p.draw(ctx!)
    return !p.isDead()
  })
  
  animationId = requestAnimationFrame(animate)
}

const initCanvas = () => {
  if (!canvas.value) return
  
  canvas.value.width = window.innerWidth
  canvas.value.height = window.innerHeight
  ctx = canvas.value.getContext('2d')
  
  if (!ctx) return
  
  // 绘制渐变背景
  const gradient = ctx.createLinearGradient(0, 0, 0, canvas.value.height)
  gradient.addColorStop(0, '#0a0a1e')
  gradient.addColorStop(1, '#1a1a3e')
  ctx.fillStyle = gradient
  ctx.fillRect(0, 0, canvas.value.width, canvas.value.height)
  
  animate()
  
  // 定时发射烟花
  const fireworkInterval = setInterval(() => {
    if (!props.show) {
      clearInterval(fireworkInterval)
      return
    }
    createFirework()
  }, 800)
  
  // 初始爆发
  for (let i = 0; i < 5; i++) {
    setTimeout(() => createFirework(), i * 200)
  }
}

const handleClick = () => {
  emit('close')
}

const getRandomEmoji = () => {
  return emojis[Math.floor(Math.random() * emojis.length)]
}

const getEmojiStyle = (index: number) => {
  return {
    left: `${Math.random() * 100}%`,
    animationDelay: `${Math.random() * 2}s`,
    animationDuration: `${Math.random() * 2 + 3}s`
  }
}

watch(() => props.show, (newVal) => {
  if (newVal) {
    setTimeout(initCanvas, 100)
  } else {
    if (animationId) {
      cancelAnimationFrame(animationId)
      animationId = null
    }
    particles = []
  }
})

onUnmounted(() => {
  if (animationId) {
    cancelAnimationFrame(animationId)
  }
})
</script>

<style scoped>
.fireworks-container {
  position: fixed;
  top: 0;
  left: 0;
  width: 100vw;
  height: 100vh;
  z-index: 99999;
  cursor: pointer;
  overflow: hidden;
}

.fireworks-canvas {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.celebration-text {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  text-align: center;
  color: white;
  z-index: 10;
  pointer-events: none;
}

.main-text {
  font-size: 48px;
  font-weight: 700;
  background: linear-gradient(135deg, #667eea, #764ba2, #f093fb, #43e97b);
  background-size: 200% 200%;
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  animation: gradient-shift 3s ease infinite, bounce 2s ease-in-out infinite;
  text-shadow: 0 0 30px rgba(255, 255, 255, 0.5);
  margin-bottom: 20px;
}

.sub-text {
  font-size: 24px;
  opacity: 0.9;
  animation: pulse 2s ease-in-out infinite;
}

.emoji-rain {
  position: absolute;
  top: -100px;
  left: 50%;
  transform: translateX(-50%);
  width: 200%;
  pointer-events: none;
}

.emoji {
  position: absolute;
  font-size: 32px;
  animation: fall linear infinite;
  opacity: 0.8;
}

@keyframes gradient-shift {
  0%, 100% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
}

@keyframes bounce {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-20px); }
}

@keyframes pulse {
  0%, 100% { opacity: 0.9; }
  50% { opacity: 0.5; }
}

@keyframes fall {
  0% {
    transform: translateY(0) rotate(0deg);
    opacity: 0;
  }
  10% {
    opacity: 0.8;
  }
  90% {
    opacity: 0.8;
  }
  100% {
    transform: translateY(100vh) rotate(360deg);
    opacity: 0;
  }
}

.fireworks-fade-enter-active,
.fireworks-fade-leave-active {
  transition: opacity 0.5s ease;
}

.fireworks-fade-enter-from,
.fireworks-fade-leave-to {
  opacity: 0;
}

/* 移动端适配 */
@media (max-width: 768px) {
  .main-text {
    font-size: 32px;
  }
  
  .sub-text {
    font-size: 18px;
  }
  
  .emoji {
    font-size: 24px;
  }
}
</style>
