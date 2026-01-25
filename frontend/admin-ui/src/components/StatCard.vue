<template>
  <div class="stat-card" :class="`stat-card--${type}`">
    <div class="stat-icon">
      <slot name="icon"></slot>
    </div>
    <div class="stat-content">
      <div class="stat-label">{{ label }}</div>
      <div class="stat-value">{{ animatedValue }}</div>
      <div v-if="trend" class="stat-trend" :class="trend > 0 ? 'up' : 'down'">
        <el-icon><ArrowUp v-if="trend > 0" /><ArrowDown v-else /></el-icon>
        {{ trend > 0 ? '+' : '' }}{{ trend }}%
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue'
import { ArrowUp, ArrowDown } from '@element-plus/icons-vue'

interface Props {
  label: string
  value: number
  trend?: number
  type?: 'primary' | 'success' | 'warning' | 'danger' | 'accent' | 'info'
}

const props = withDefaults(defineProps<Props>(), {
  type: 'primary'
})

const animatedValue = ref(0)

const animateValue = () => {
  const duration = 1000
  const start = 0
  const end = props.value
  const startTime = performance.now()
  
  const animate = (currentTime: number) => {
    const elapsed = currentTime - startTime
    const progress = Math.min(elapsed / duration, 1)
    animatedValue.value = Math.floor(start + (end - start) * progress)
    
    if (progress < 1) {
      requestAnimationFrame(animate)
    }
  }
  
  requestAnimationFrame(animate)
}

watch(() => props.value, () => {
  animateValue()
})

onMounted(() => {
  animateValue()
})
</script>

<style scoped lang="scss">
.stat-card {
  display: flex;
  align-items: center;
  gap: var(--spacing-lg);
  padding: var(--spacing-lg);
  border-radius: var(--radius-lg);
  background: white;
  box-shadow: var(--shadow-sm);
  transition: all var(--transition-base);
  position: relative;
  overflow: hidden;
  
  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 4px;
  }
  
  &:hover {
    box-shadow: var(--shadow-lg);
    transform: translateY(-4px);
  }
  
  &--primary::before {
    background: var(--primary-gradient);
  }
  
  &--success::before {
    background: var(--success-gradient);
  }
  
  &--warning::before {
    background: var(--warning-gradient);
  }
  
  &--danger::before {
    background: var(--danger-gradient);
  }
  
  &--accent::before {
    background: var(--accent-gradient);
  }
  
  &--info::before {
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
  }
}

.stat-icon {
  width: 56px;
  height: 56px;
  border-radius: var(--radius-md);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
  
  .stat-card--primary & {
    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
    color: var(--primary-color);
  }
  
  .stat-card--success & {
    background: linear-gradient(135deg, rgba(67, 233, 123, 0.1) 0%, rgba(56, 249, 215, 0.1) 100%);
    color: var(--success-color);
  }
  
  .stat-card--warning & {
    background: linear-gradient(135deg, rgba(255, 200, 55, 0.1) 0%, rgba(255, 128, 8, 0.1) 100%);
    color: var(--warning-color);
  }
  
  .stat-card--danger & {
    background: linear-gradient(135deg, rgba(245, 87, 108, 0.1) 0%, rgba(240, 147, 251, 0.1) 100%);
    color: var(--danger-color);
  }
  
  .stat-card--accent & {
    background: linear-gradient(135deg, rgba(79, 172, 254, 0.1) 0%, rgba(0, 242, 254, 0.1) 100%);
    color: var(--accent-color);
  }
  
  .stat-card--info & {
    background: linear-gradient(135deg, rgba(116, 185, 255, 0.1) 0%, rgba(9, 132, 227, 0.1) 100%);
    color: #0984e3;
  }
}

.stat-content {
  flex: 1;
}

.stat-label {
  font-size: var(--text-sm);
  color: var(--text-secondary);
  margin-bottom: 4px;
}

.stat-value {
  font-size: var(--text-3xl);
  font-weight: 700;
  background: var(--primary-gradient);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  
  .stat-card--success & {
    background: var(--success-gradient);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
  
  .stat-card--warning & {
    background: var(--warning-gradient);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
  
  .stat-card--danger & {
    background: var(--danger-gradient);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
  
  .stat-card--accent & {
    background: var(--accent-gradient);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
  
  .stat-card--info & {
    background: linear-gradient(135deg, #74b9ff 0%, #0984e3 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
}

.stat-trend {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: var(--text-sm);
  font-weight: 600;
  margin-top: 4px;
  
  &.up {
    color: var(--success-color);
  }
  
  &.down {
    color: var(--danger-color);
  }
}
</style>
