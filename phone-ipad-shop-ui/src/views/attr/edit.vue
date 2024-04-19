<template>
    <div class="edit-popup">
        <popup
            ref="popupRef"
            :title="popupTitle"
            :async="true"
            width="550px"
            :clickModalClose="true"
            @confirm="handleSubmit"
            @close="handleClose"
        >
            <el-form ref="formRef" :model="formData" label-width="84px" :rules="formRules">
                <el-form-item label="属性名" prop="attrName">
                    <el-input v-model="formData.attrName" placeholder="请输入属性名" />
                </el-form-item>
                <el-form-item label="属性值" prop="attrValue">
                    <el-input
                        v-model="formData.attrValue"
                        placeholder="请输入属性值"
                        type="textarea"
                        :autosize="{ minRows: 4, maxRows: 6 }"
                    />
                </el-form-item>
                <el-form-item label="库存" prop="stock">
                    <el-input-number v-model="formData.stock" :max="9999" />
                </el-form-item>
                <el-form-item label="价格" prop="price">
                    <el-input v-model="formData.price" placeholder="请输入价格" />
                </el-form-item>
                <el-form-item label="排序" prop="sort">
                    <el-input v-model="formData.sort" placeholder="请输入排序" />
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import {  attrEdit, attrAdd, attrDetail } from '@/api/attr'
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
const mode = ref('add')
const popupTitle = computed(() => {
    return mode.value == 'edit' ? '编辑商品属性' : '新增商品属性'
})

const formData = reactive({
    id: '',
    goodsId: '',
    attrName: '',
    attrValue: '',
    stock: 0,
    price: '',
    sort: '',
})

const formRules = {
    id: [
        {
            required: true,
            message: '请输入主键',
            trigger: ['blur']
        }
    ],
    goodsId: [
        {
            required: true,
            message: '请输入商品id',
            trigger: ['blur']
        }
    ],
    attrName: [
        {
            required: true,
            message: '请输入属性名',
            trigger: ['blur']
        }
    ],
    attrValue: [
        {
            required: true,
            message: '请输入属性值',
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
    price: [
        {
            required: true,
            message: '请输入价格',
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
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await attrEdit(data) : await attrAdd(data)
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
    const data = await attrDetail({
        id: row.id
    })
    setFormData(data)
}

const handleClose = () => {
    emit('close')
}

defineExpose({
    open,
    setFormData,
    getDetail
})
</script>
