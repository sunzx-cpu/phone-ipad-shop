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
                <el-form-item label="商品名称" prop="goodsName">
                    <el-input v-model="formData.goodsName" placeholder="请输入商品名称" />
                </el-form-item>
                <el-form-item label="商品图片" prop="image">
                    <material-picker v-model="formData.image" />
                </el-form-item>
                <el-form-item label="商品价格" prop="price">
                    <el-input v-model="formData.price" placeholder="请输入商品价格" />
                </el-form-item>
                <el-form-item label="购买数量" prop="payNum">
                    <el-input v-model="formData.payNum" placeholder="请输入购买数量" />
                </el-form-item>
                <el-form-item label="是否评价，0-未评价，1-已评价" prop="isReply">
                    <el-radio-group v-model="formData.isReply" placeholder="请选择是否评价，0-未评价，1-已评价">
                        <el-radio
                            v-for="(item, index) in dictData.is_reply"
                            :key="index"
                            :label="parseInt(item.value)"
                            :disabled="!item.status"
                        >
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import {  infoEdit, infoAdd, infoDetail } from '@/api/info'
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
    return mode.value == 'edit' ? '编辑商品订单详情' : '新增商品订单详情'
})

const formData = reactive({
    id: '',
    goodsName: '',
    image: '',
    price: '',
    payNum: '',
    isReply: '',
})

const formRules = {
    goodsName: [
        {
            required: true,
            message: '请输入商品名称',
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
    price: [
        {
            required: true,
            message: '请输入商品价格',
            trigger: ['blur']
        }
    ],
    payNum: [
        {
            required: true,
            message: '请输入购买数量',
            trigger: ['blur']
        }
    ],
    isReply: [
        {
            required: true,
            message: '请选择是否评价，0-未评价，1-已评价',
            trigger: ['blur']
        }
    ],
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await infoEdit(data) : await infoAdd(data)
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
    const data = await infoDetail({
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
