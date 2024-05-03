<template>
    <div class="edit-popup">
        <popup ref="popupRef" :title="popupTitle" :async="true" width="750px" :clickModalClose="true"
            @confirm="handleSubmit" @close="handleClose">
            <el-form ref="formRef" :model="formData" label-width="84px" inline :rules="formRules">
                <el-form-item label="名称" prop="goodsName">
                    <el-input v-model="formData.goodsName" placeholder="请输入名称" />
                </el-form-item>
                <el-form-item label="商品图片" prop="image">
                    <material-picker v-model="formData.image" />
                </el-form-item>
                <el-form-item label="商品简介" prop="descript">
                    <el-input v-model="formData.descript" placeholder="请输入商品简介" type="textarea"
                        :autosize="{ minRows: 4, maxRows: 6 }" />
                </el-form-item>
                <el-form-item label="分类" prop="categoryId">
                    <el-tree-select class="flex-1" v-model="formData.categoryId" :data="treeList" clearable
                        node-key="id" :props="{ label: 'name', value: 'id', children: 'children' }"
                        :default-expand-all="true" placeholder="请选择分类" check-strictly />
                </el-form-item>
                <el-form-item label="商品详情" prop="detail">
                    <editor v-model="formData.detail" :height="500" />
                </el-form-item>
                <el-form-item label="销量" prop="sales">
                    <el-input v-model="formData.sales" placeholder="请输入销量" />
                </el-form-item>
                <el-form-item label="库存" prop="stock">
                    <el-input v-model="formData.stock" placeholder="请输入库存" />
                </el-form-item>
                <el-form-item label="排序" prop="sort">
                    <el-input v-model="formData.sort" placeholder="请输入排序" />
                </el-form-item>
                <el-form-item label="是否上架" prop="isOnSale">
                    <el-radio-group v-model="formData.isOnSale" placeholder="请选择是否上架">
                        <el-radio v-for="(item, index) in dictData.is_on_sale" :key="index" :label="item.value"
                            :disabled="!item.status">
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
                <el-form-item label="是否热门" prop="isHot">
                    <el-radio-group v-model="formData.isHot" placeholder="请选择是否热门">
                        <el-radio v-for="(item, index) in dictData.is_hot" :key="index" :label="item.value"
                            :disabled="!item.status">
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
                <el-form-item label="审核状态" prop="verifyStatus">
                    <el-radio-group v-model="formData.verifyStatus" placeholder="请选择审核状态">
                        <el-radio v-for="(item, index) in dictData.verify_status" :key="index" :label="item.value"
                            :disabled="!item.status">
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
                <el-form-item label="规格" prop="specType">
                    <el-radio-group v-model="formData.specType" placeholder="请选择规格">
                        <el-radio v-for="(item, index) in dictData.spec_type" :key="index" :label="item.value"
                            :disabled="!item.status">
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
                <el-form-item label="选择规格" prop="specName" v-if="formData.specType === '1'">
                    <el-select v-model="formData.specName" placeholder="请选择规格" @change="changeSpecType">
                        <el-option v-for="(item, index) in specList" :key="index" :label="item.specName"
                            :value="item.specName" />
                    </el-select>
                </el-form-item>
                <el-form-item label="商品价格" prop="price" v-if="formData.specType === '0'">
                    <el-input v-model="formData.price" placeholder="请输入商品价格" />
                </el-form-item>
                <el-form-item label="商品属性" v-if="formData.specType === '1'">
                    <el-table class="mt-4" size="mini" :data="formData.attrs">
                        <el-table-column label="规格名称" prop="attrName" min-width="100" align="center" />
                        <el-table-column label="规格值" prop="attrValue" min-width="100" align="center" />
                        <el-table-column label="价格" prop="price" min-width="150" align="center">
                            <template #default="{ row }">
                                <el-input v-model="row.price" placeholder="请输入商品价格" />
                            </template>
                        </el-table-column>
                        <el-table-column label="库存" prop="stock" min-width="150" align="center">
                            <template #default="{ row }">
                                <el-input v-model="row.stock" placeholder="请输入商品库存" />
                            </template>
                        </el-table-column>
                    </el-table>
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import { goodsEdit, goodsAdd, goodsDetail, specSelectList } from '@/api/goods'
import { specLists } from '@/api/spec'
import { categoryLists } from '@/api/category'
import Popup from '@/components/popup/index.vue'
import feedback from '@/utils/feedback'
import type { PropType } from 'vue'
defineProps({
    dictData: {
        type: Object as PropType<Record<string, any[]>>,
        default: () => ({})
    }
})
const emit = defineEmits(['success', 'close'])
const formRef = shallowRef<FormInstance>()
const popupRef = shallowRef<InstanceType<typeof Popup>>()
const treeList = ref<any[]>([])
const specList = ref<any[]>([])
const mode = ref('add')
const popupTitle = computed(() => {
    return mode.value == 'edit' ? '编辑商品' : '新增商品'
})

const formData = reactive({
    id: '',
    goodsName: '',
    image: '',
    descript: '',
    detail: '',
    categoryId: '',
    price: '',
    sales: '',
    stock: '',
    sort: '',
    isOnSale: '',
    isHot: '',
    verifyStatus: '',
    specType: '',
    specName: '',
    attrs: [],
    discPrice: ''
})

const formRules = {
    id: [
        {
            required: true,
            message: '请输入主键',
            trigger: ['blur']
        }
    ],
    goodsName: [
        {
            required: true,
            message: '请输入名称',
            trigger: ['blur']
        }
    ],
    image: [
        {
            required: true,
            message: '请选择商品图片',
            trigger: ['blur']
        }
    ],
    descript: [
        {
            required: true,
            message: '请输入商品简介',
            trigger: ['blur']
        }
    ],
    detail: [
        {
            required: true,
            message: '请输入商品详情',
            trigger: ['blur']
        }
    ],
    categoryId: [
        {
            required: true,
            message: '请选择分类id',
            trigger: ['blur']
        }
    ],
    price: [
        {
            required: true,
            message: '请输入商品价格',
            trigger: ['blur']
        }
    ],
    sales: [
        {
            required: true,
            message: '请输入销量',
            trigger: ['blur']
        }
    ],
    stock: [
        {
            required: true,
            message: '请输入库存',
            trigger: ['blur']
        }
    ],
    sort: [
        {
            required: true,
            message: '请输入排序',
            trigger: ['blur']
        }
    ],
    isOnSale: [
        {
            required: true,
            message: '请选择是否上架',
            trigger: ['blur']
        }
    ],
    isHot: [
        {
            required: true,
            message: '请选择是否热门',
            trigger: ['blur']
        }
    ]
}

const changeSpecType = async () => {
    const data: any = await specLists()
    formData.attrs = data.lists
    formData.attrs.forEach((item) => {
        item.attrName = item.specName
        item.attrValue = item.specValue
        item.price = 0
        item.stock = 0
    })
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await goodsEdit(data) : await goodsAdd(data)
    popupRef.value?.close()
    feedback.msgSuccess('操作成功')
    emit('success')
}

const open = (type = 'add') => {
    mode.value = type
    popupRef.value?.open()
}

const setFormData = async (data: Record<string, any>) => {
    for (const key in formData) {
        if (data[key] != null && data[key] != undefined) {
            //@ts-ignore
            formData[key] = data[key]
        }
    }
}

const getDetail = async (row: Record<string, any>) => {
    const data = await goodsDetail({
        id: row.id
    })
    setFormData(data)
}

const handleClose = () => {
    emit('close')
}

const getLists = async () => {
    const data: any = await categoryLists()
    treeList.value = data
}

const getSpecList = async () => {
    const data: any = await specSelectList()
    specList.value = data
}

getLists()
getSpecList()

defineExpose({
    open,
    setFormData,
    getDetail
})
</script>
