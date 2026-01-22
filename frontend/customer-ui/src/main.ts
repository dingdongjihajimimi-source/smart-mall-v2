import { createApp } from 'vue'
import { Lazyload, ConfigProvider } from 'vant'
import 'vant/lib/index.css'
import App from './App.vue'
import router from './router'
import '@/styles/index.css'

const app = createApp(App)

app.use(router)
app.use(Lazyload)
app.use(ConfigProvider)

app.mount('#app')
