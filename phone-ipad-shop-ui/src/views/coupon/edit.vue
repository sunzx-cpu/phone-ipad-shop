<template>
    <div class="edit-popup">
        <popup ref="popupRef" :title="popupTitle" :async="true" width="550px" :clickModalClose="true"
            @confirm="handleSubmit" @close="handleClose">
            <el-form ref="formRef" :model="formData" label-width="84px" :rules="formRules">
                <el-form-item label="名称" prop="name">
                    <el-input v-model="formData.name" placeholder="请输入名称" />
                </el-form-item>
                <el-form-item label="标签" prop="tag">
                    <el-input v-model="formData.tag" placeholder="请输入标签" />
                </el-form-item>
                <el-form-item label="面值" prop="price">
                    <el-input-number v-model="formData.price" :max="9999" />
                </el-form-item>
                <el-form-item label="最小使用金额" prop="minPrice">
                    <el-input-number v-model="formData.minPrice" :max="9999" />
                </el-form-item>
                <el-form-item label="使用说明" prop="instr">
                    <el-input v-model="formData.instr" placeholder="请输入使用说明" />
                </el-form-item>
                <el-form-item label="开始时间" prop="startTime">
                    <el-date-picker v-model="formData.startTime" type="datetime" format="YYYY-MM-DD HH:mm:ss"
                        value-format="YYYY-MM-DD HH:mm:ss" placeholder="选择开始时间" />
                </el-form-item>
                <el-form-item label="结束时间" prop="endTime">
                    <el-date-picker v-model="formData.endTime" type="datetime" format="YYYY-MM-DD HH:mm:ss"
                        value-format="YYYY-MM-DD HH:mm:ss" placeholder="选择结束时间" />
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import { couponEdit, couponAdd, couponDetail } from '@/api/coupon'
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
    return mode.value == 'edit' ? '编辑优惠券' : '新增优惠券'
})

const formData = reactive({
    id: '',
    name: '',
    tag: '',
    price: 0,
    instr: '',
    startTime: '',
    endTime: '',
    minPrice: ''
})

const formRules = {
    id: [
        {
            required: true,
            message: '请输入主键',
            trigger: ['blur']
        }
    ],
    name: [
        {
            required: true,
            message: '请输入名称',
            trigger: ['blur']
        }
    ],
    tag: [
        {
            required: true,
            message: '请输入标签',
            trigger: ['blur']
        }
    ],
    price: [
        {
            required: true,
            message: '请输入面值',
            trigger: ['blur']
        }
    ],
    minPrice: [
        {
            required: true,
            message: '请输入最小使用金额',
            trigger: ['blur']
        }
    ],
    instr: [
        {
            required: true,
            message: '请输入使用说明',
            trigger: ['blur']
        }
    ],
    startTime: [
        {
            required: true,
            message: '请输入开始时间',
            trigger: ['blur']
        }
    ],
    endTime: [
        {
            required: true,
            message: '请输入结束时间',
            trigger: ['blur']
        }
    ]
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await couponEdit(data) : await couponAdd(data)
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
    const data = await couponDetail({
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
