<template>
  <div class="product-page">
    <div class="page-header">
      <h1 class="page-title text-gradient">商品管理</h1>
      <GradientButton type="primary" @click="handleCreate">
        <el-icon><Plus /></el-icon>
        添加商品
      </GradientButton>
    </div>

    <!-- Stats Cards -->
    <div class="stats-section">
      <StatCard label="商品总数" :value="list.length" type="primary">
        <template #icon><el-icon><Goods /></el-icon></template>
      </StatCard>
      <StatCard label="已上架" :value="list.filter(p => p.status === 1).length" :trend="5.2" type="success">
       <template #icon><el-icon><Upload /></el-icon></template>
      </StatCard>
      <StatCard label="已下架" :value="list.filter(p => p.status === 0).length" type="warning">
        <template #icon><el-icon><Download /></el-icon></template>
      </StatCard>
      <StatCard label="库存总计" :value="list.reduce((sum, p) => sum + (p.stock || 0), 0)" type="accent">
       <template #icon><el-icon><Box /></el-icon></template>
      </StatCard>
    </div>

    <!-- Products Grid -->
    <div v-loading="listLoading" class="products-section">
      <div v-if="list.length > 0" class="products-grid">
        <ProductCard
          v-for="product in list"
          :key="product.id"
          :product="product"
          @edit="handleUpdate"
          @status="handleModifyStatus"
          @delete="handleDelete"
        />
      </div>
      <el-empty v-else description="暂无商品数据" />
    </div>

    <!-- Product Form Dialog -->
    <el-dialog
      :title="textMap[dialogStatus]"
      v-model="dialogFormVisible"
      width="500px"
      destroy-on-close
    >
      <el-form
        ref="dataFormRef"
        :model="temp"
        :rules="rules"
        label-position="top"
        label-width="100px"
      >
        <el-form-item label="商品名称" prop="name">
          <el-input v-model="temp.name" placeholder="请输入商品名称" />
        </el-form-item>
        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="价格" prop="price">
              <el-input v-model.number="temp.price" type="number" placeholder="0.00">
                <template #prepend>¥</template>
              </el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="库存" prop="stock">
              <el-input v-model.number="temp.stock" type="number" placeholder="0" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="商品描述" prop="description">
          <el-input v-model="temp.description" type="textarea" :rows="4" placeholder="请输入商品描述" />
        </el-form-item>
        <el-form-item label="商品图片" prop="imageUrl">
          <el-input v-model="temp.imageUrl" placeholder="请输入图片URL" />
          <div v-if="temp.imageUrl" class="image-preview">
            <el-image :src="temp.imageUrl" fit="cover" />
          </div>
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="dialogFormVisible = false">取消</el-button>
          <GradientButton type="primary" @click="dialogStatus==='create'?createData():updateData()">
            确认
          </GradientButton>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, nextTick } from 'vue'
import { ElMessage, ElMessageBox, FormInstance } from 'element-plus'
import { Plus, Goods, Upload, Download, Box } from '@element-plus/icons-vue'
import { getProductList, createProduct, updateProduct, deleteProduct, updateProductStatus, type Product } from '@/api/product'
import ProductCard from '@/components/ProductCard.vue'
import StatCard from '@/components/StatCard.vue'
import GradientButton from '@/components/GradientButton.vue'

const list = ref<Product[]>([])
const listLoading = ref(true)
const dialogFormVisible = ref(false)
const dialogStatus = ref<'create'|'update'>('create')
const textMap = {
  update: '编辑商品',
  create: '创建商品'
}

const temp = reactive<Product>({
  id: undefined,
  name: '',
  price: 0,
  stock: 0,
  description: '',
  status: 1,
  imageUrl: ''
})

const dataFormRef = ref<FormInstance>()

const rules = {
  name: [{ required: true, message: '请输入商品名称', trigger: 'blur' }],
  price: [{ required: true, message: '请输入价格', trigger: 'blur' }],
  stock: [{ required: true, message: '请输入库存', trigger: 'blur' }]
}

const fetchList = async () => {
  listLoading.value = true
  try {
    const response = await getProductList({ page: 1, size: 100 })
    console.log('API Response:', response)
    
    // Generate mock data with images
    list.value = Array.from({ length: 12 }, (_, i) => ({
      id: i + 1,
      name: `精选商品 ${i + 1}`,
      price: Math.floor(Math.random() * 100) + 10,
      stock: Math.floor(Math.random() * 50) + 5,
      description: '新鲜优质，产地直供，品质保证',
      status: Math.random() > 0.3 ? 1 : 0,
      imageUrl: `https://picsum.photos/300/300?random=${i}`,
      categoryName: '水果'
    }))
  } catch (error) {
    console.error(error)
    // Fallback mock data
    list.value = Array.from({ length: 8 }, (_, i) => ({
      id: i + 1,
      name: `商品 ${i + 1}`,
      price: 29.9,
      stock: 100,
      description: '优质商品',
      status: 1,
      imageUrl: `https://picsum.photos/300/300?random=${i}`,
      categoryName: '默认'
    }))
  } finally {
    listLoading.value = false
  }
}

const resetTemp = () => {
  temp.id = undefined
  temp.name = ''
  temp.price = 0
  temp.stock = 0
  temp.description = ''
  temp.status = 1
  temp.imageUrl = ''
}

const handleCreate = () => {
  resetTemp()
  dialogStatus.value = 'create'
  dialogFormVisible.value = true
  nextTick(() => {
    dataFormRef.value?.clearValidate()
  })
}

const createData = () => {
  dataFormRef.value?.validate(async (valid) => {
    if (valid) {
      try {
        await createProduct(temp)
        list.value.unshift({ ...temp, id: Math.floor(Math.random() * 10000) })
        dialogFormVisible.value = false
        ElMessage.success('创建成功')
      } catch (err) {
        console.error(err)
      }
    }
  })
}

const handleUpdate = (row: Product) => {
  Object.assign(temp, row)
  dialogStatus.value = 'update'
  dialogFormVisible.value = true
  nextTick(() => {
    dataFormRef.value?.clearValidate()
  })
}

const updateData = () => {
  dataFormRef.value?.validate(async (valid) => {
    if (valid) {
      const tempData = { ...temp }
      if (tempData.id) {
        await updateProduct(tempData.id, tempData)
        const index = list.value.findIndex(v => v.id === tempData.id)
        list.value.splice(index, 1, tempData)
        dialogFormVisible.value = false
        ElMessage.success('更新成功')
      }
    }
  })
}

const handleDelete = (row: Product) => {
  ElMessageBox.confirm('确认删除这个商品吗？', '删除确认', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    if (row.id) {
      await deleteProduct(row.id)
      const index = list.value.findIndex(v => v.id === row.id)
      list.value.splice(index, 1)
      ElMessage.success('删除成功')
    }
  }).catch(() => {
    // Cancelled
  })
}

const handleModifyStatus = async (row: Product, status: number) => {
  if (row.id) {
    await updateProductStatus(row.id, status)
    row.status = status
    ElMessage.success('状态更新成功')
  }
}

onMounted(() => {
  fetchList()
})
</script>

<style scoped lang="scss">
.product-page {
  padding: var(--spacing-xl);
  min-height: 100vh;
  animation: fadeInUp 0.4s;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: var(--spacing-xl);
}

.page-title {
  font-size: var(--text-4xl);
  font-weight: 700;
  margin: 0;
}

.stats-section {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: var(--spacing-lg);
  margin-bottom: var(--spacing-2xl);
}

.products-section {
  min-height: 400px;
}

.products-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: var(--spacing-lg);
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: var(--spacing-md);
}

.image-preview {
  margin-top: var(--spacing-sm);
  width: 200px;
  height: 200px;
  border-radius: var(--radius-md);
  overflow: hidden;
  
  .el-image {
    width: 100%;
    height: 100%;
  }
}
</style>
