<template>
  <div class="ai-chat-container">
    <!-- 悬浮按钮 -->
    <div 
      class="chat-fab" 
      :class="{ 'is-open': isOpen }"
      @click="toggleChat"
    >
      <div class="fab-icon">
        <span v-if="!isOpen">💬</span>
        <span v-else>✕</span>
      </div>
      <div v-if="!isOpen && unreadCount > 0" class="unread-badge">
        {{ unreadCount }}
      </div>
    </div>

    <!-- 聊天窗口 -->
    <Transition name="chat-slide">
      <div v-if="isOpen" class="chat-window glass-card">
        <!-- 头部 -->
        <div class="chat-header">
          <div class="header-avatar">🤖</div>
          <div class="header-info">
            <div class="header-title">小鲜客服</div>
            <div class="header-status">
              <span class="status-dot"></span>
              在线
            </div>
          </div>
          <button class="close-btn" @click="isOpen = false">✕</button>
        </div>

        <!-- 消息列表 -->
        <div class="chat-messages" ref="messagesContainer">
          <!-- 欢迎消息 -->
          <div class="message bot-message">
            <div class="message-avatar">🤖</div>
            <div class="message-content">
              <div class="message-bubble">
                您好！我是小鲜，「优选每日鲜」的 AI 客服助手 🍎
                <br><br>
                您可以问我：
                <ul>
                  <li>有什么新鲜水果推荐？</li>
                  <li>XX商品还有货吗？</li>
                  <li>配送需要多久？</li>
                </ul>
              </div>
            </div>
          </div>

          <!-- 消息历史 -->
          <template v-for="(msg, index) in messages" :key="index">
            <!-- 只显示有内容的消息，空消息会用typing indicator代替 -->
            <div 
              v-if="msg.content || msg.role === 'user'" 
              class="message" 
              :class="msg.role === 'user' ? 'user-message' : 'bot-message'"
            >
              <div class="message-avatar">
                {{ msg.role === 'user' ? '👤' : '🤖' }}
              </div>
              <div class="message-content">
                <div class="message-bubble" v-html="formatMessage(msg.content)"></div>
              </div>
            </div>
          </template>

          <!-- 正在输入指示器 -->
          <div v-if="isTyping" class="message bot-message">
            <div class="message-avatar">🤖</div>
            <div class="message-content">
              <div class="message-bubble typing-indicator">
                <span></span>
                <span></span>
                <span></span>
              </div>
            </div>
          </div>
        </div>

        <!-- 输入区域 -->
        <div class="chat-input">
          <input
            v-model="inputText"
            type="text"
            placeholder="请输入您的问题..."
            @keyup.enter="sendMessage"
            :disabled="isTyping"
          />
          <button 
            class="send-btn" 
            @click="sendMessage"
            :disabled="!inputText.trim() || isTyping"
          >
            发送
          </button>
        </div>
      </div>
    </Transition>
  </div>
</template>

<script setup lang="ts">
import { ref, nextTick, onMounted } from 'vue'

interface Message {
  role: 'user' | 'bot'
  content: string
}

const isOpen = ref(false)
const inputText = ref('')
const messages = ref<Message[]>([])
const isTyping = ref(false)
const unreadCount = ref(0)
const messagesContainer = ref<HTMLElement | null>(null)

// AI 服务地址
const AI_SERVICE_URL = '/api/ai'

const toggleChat = () => {
  isOpen.value = !isOpen.value
  if (isOpen.value) {
    unreadCount.value = 0
  }
}

const scrollToBottom = () => {
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })
}

const formatMessage = (text: string) => {
  // 简单的 markdown 处理
  return text
    .replace(/\n/g, '<br>')
    .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
    .replace(/\*(.*?)\*/g, '<em>$1</em>')
}

const sendMessage = async () => {
  const text = inputText.value.trim()
  if (!text || isTyping.value) return

  // 添加用户消息
  messages.value.push({ role: 'user', content: text })
  inputText.value = ''
  scrollToBottom()

  // 显示正在输入
  isTyping.value = true

  // 准备接收流式响应
  let botMessage = ''
  messages.value.push({ role: 'bot', content: '' })
  const botMsgIndex = messages.value.length - 1

  try {
    // 使用 EventSource 进行流式请求
    const url = `${AI_SERVICE_URL}/chat/stream?message=${encodeURIComponent(text)}`
    
    const response = await fetch(url, {
      method: 'GET',
      headers: {
        'Accept': 'text/event-stream',
      }
    })

    if (!response.ok) {
      throw new Error('请求失败')
    }

    const reader = response.body?.getReader()
    const decoder = new TextDecoder()

    if (reader) {
      while (true) {
        const { done, value } = await reader.read()
        if (done) break

        const chunk = decoder.decode(value)
        const lines = chunk.split('\n')

        for (const line of lines) {
          if (line.startsWith('data: ')) {
            const data = line.slice(6)
            if (data === '[DONE]') {
              break
            }
            try {
              const json = JSON.parse(data)
              if (json.content) {
                botMessage += json.content
                messages.value[botMsgIndex].content = botMessage
                scrollToBottom()
              }
            } catch (e) {
              // 忽略解析错误
            }
          }
        }
      }
    }
  } catch (error) {
    console.error('聊天请求失败:', error)
    messages.value[botMsgIndex].content = '抱歉，我暂时无法回复，请稍后再试 😅'
  } finally {
    isTyping.value = false
    scrollToBottom()
  }
}

onMounted(() => {
  // 3秒后显示未读提示
  setTimeout(() => {
    if (!isOpen.value) {
      unreadCount.value = 1
    }
  }, 3000)
})
</script>

<style scoped>
.ai-chat-container {
  position: fixed;
  bottom: 80px;
  right: 20px;
  z-index: 9999;
}

/* 悬浮按钮 */
.chat-fab {
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: var(--primary-gradient);
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
  transition: all 0.3s ease;
  position: relative;
}

.chat-fab:hover {
  transform: scale(1.1);
  box-shadow: 0 6px 25px rgba(102, 126, 234, 0.5);
}

.chat-fab.is-open {
  background: var(--danger-gradient);
}

.fab-icon {
  font-size: 24px;
  color: white;
}

.unread-badge {
  position: absolute;
  top: -5px;
  right: -5px;
  width: 20px;
  height: 20px;
  background: var(--danger-gradient);
  border-radius: 50%;
  color: white;
  font-size: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  animation: pulse 2s infinite;
}

/* 聊天窗口 */
.chat-window {
  position: absolute;
  bottom: 70px;
  right: 0;
  width: 360px;
  height: 500px;
  border-radius: var(--radius-xl);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
}

/* 头部 */
.chat-header {
  padding: 16px;
  background: var(--primary-gradient);
  color: white;
  display: flex;
  align-items: center;
  gap: 12px;
}

.header-avatar {
  width: 40px;
  height: 40px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
}

.header-info {
  flex: 1;
}

.header-title {
  font-size: 16px;
  font-weight: 600;
}

.header-status {
  font-size: 12px;
  opacity: 0.9;
  display: flex;
  align-items: center;
  gap: 4px;
}

.status-dot {
  width: 6px;
  height: 6px;
  background: #4ade80;
  border-radius: 50%;
  animation: pulse 2s infinite;
}

.close-btn {
  width: 32px;
  height: 32px;
  border: none;
  background: rgba(255, 255, 255, 0.2);
  color: white;
  border-radius: 50%;
  cursor: pointer;
  font-size: 16px;
  transition: all 0.2s;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

/* 消息列表 */
.chat-messages {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  background: var(--bg-secondary);
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.message {
  display: flex;
  gap: 8px;
  max-width: 85%;
}

.user-message {
  align-self: flex-end;
  flex-direction: row-reverse;
}

.bot-message {
  align-self: flex-start;
}

.message-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 16px;
  flex-shrink: 0;
  box-shadow: var(--shadow-sm);
}

.message-bubble {
  padding: 12px 16px;
  border-radius: 16px;
  font-size: 14px;
  line-height: 1.5;
}

.bot-message .message-bubble {
  background: white;
  color: var(--text-primary);
  border-bottom-left-radius: 4px;
  box-shadow: var(--shadow-sm);
}

.user-message .message-bubble {
  background: var(--primary-gradient);
  color: white;
  border-bottom-right-radius: 4px;
}

.message-bubble ul {
  margin: 8px 0 0 0;
  padding-left: 20px;
}

.message-bubble li {
  margin: 4px 0;
}

/* 正在输入指示器 */
.typing-indicator {
  display: flex;
  gap: 4px;
  padding: 16px !important;
}

.typing-indicator span {
  width: 8px;
  height: 8px;
  background: var(--text-tertiary);
  border-radius: 50%;
  animation: typing 1.4s ease-in-out infinite;
}

.typing-indicator span:nth-child(2) {
  animation-delay: 0.2s;
}

.typing-indicator span:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes typing {
  0%, 60%, 100% {
    transform: translateY(0);
  }
  30% {
    transform: translateY(-8px);
  }
}

/* 输入区域 */
.chat-input {
  padding: 12px 16px;
  background: white;
  display: flex;
  gap: 8px;
  border-top: 1px solid var(--glass-border);
}

.chat-input input {
  flex: 1;
  padding: 10px 16px;
  border: 1px solid var(--glass-border);
  border-radius: var(--radius-full);
  font-size: 14px;
  outline: none;
  transition: all 0.2s;
}

.chat-input input:focus {
  border-color: var(--primary-color);
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.send-btn {
  padding: 10px 20px;
  background: var(--primary-gradient);
  color: white;
  border: none;
  border-radius: var(--radius-full);
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.send-btn:hover:not(:disabled) {
  transform: scale(1.05);
}

.send-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

/* 动画 */
.chat-slide-enter-active,
.chat-slide-leave-active {
  transition: all 0.3s ease;
}

.chat-slide-enter-from,
.chat-slide-leave-to {
  opacity: 0;
  transform: translateY(20px) scale(0.95);
}

@keyframes pulse {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.5;
  }
}

/* 移动端适配 */
@media (max-width: 480px) {
  .ai-chat-container {
    bottom: 70px;
    right: 10px;
  }

  .chat-window {
    width: calc(100vw - 20px);
    height: 70vh;
    right: -10px;
  }
}
</style>
