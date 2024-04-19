<template>
    <div class="edit-popup">
        <popup ref="popupRef" :title="popupTitle" :async="true" width="550px" :clickModalClose="true"
            @confirm="handleSubmit" @close="handleClose">
            <el-form ref="formRef" :model="formData" label-width="84px" :rules="formRules">
                <el-form-item label="收货人姓名" prop="realName">
                    <el-input v-model="formData.realName" placeholder="请输入收货人姓名" />
                </el-form-item>
                <el-form-item label="收货人电话" prop="phone">
                    <el-input v-model="formData.phone" placeholder="请输入收货人电话" />
                </el-form-item>
                <el-form-item label="收货人所在省" prop="province">
                    <el-input v-model="formData.province" placeholder="请输入收货人所在省" />
                </el-form-item>
                <el-form-item label="收货人所在市" prop="city">
                    <el-input v-model="formData.city" placeholder="请输入收货人所在市" />
                </el-form-item>
                <el-form-item label="城市id" prop="cityId">
                    <el-input v-model="formData.cityId" placeholder="请输入城市id" />
                </el-form-item>
                <el-form-item label="收货人所在区" prop="district">
                    <el-input v-model="formData.district" placeholder="请输入收货人所在区" />
                </el-form-item>
                <el-form-item label="收货人详细地址" prop="detail">
                    <el-input v-model="formData.detail" placeholder="请输入收货人详细地址" />
                </el-form-item>
                <el-form-item label="邮编" prop="postCode">
                    <el-input v-model="formData.postCode" placeholder="请输入邮编" />
                </el-form-item>
                <el-form-item label="是否默认" prop="isDefault">
                    <el-select class="flex-1" v-model="formData.isDefault" placeholder="请选择是否默认">
                        <el-option v-for="(item, index) in dictData.is_default" :key="index" :label="item.name"
                            :value="item.value" clearable :disabled="!item.status" />
                    </el-select>
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import { addressEdit, addressAdd, addressDetail } from '@/api/address'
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
    return mode.value == 'edit' ? '编辑用户地址' : '新增用户地址'
})

const formData = reactive({
    id: '',
    userId: '',
    realName: '',
    phone: '',
    province: '',
    city: '',
    cityId: '',
    district: '',
    detail: '',
    postCode: '',
    isDefault: ''
})

const formRules = {
    id: [
        {
            required: true,
            message: '请输入主键',
            trigger: ['blur']
        }
    ],
    userId: [
        {
            required: true,
            message: '请输入用户ID',
            trigger: ['blur']
        }
    ],
    realName: [
        {
            required: true,
            message: '请输入收货人姓名',
            trigger: ['blur']
        }
    ],
    phone: [
        {
            required: true,
            message: '请输入收货人电话',
            trigger: ['blur']
        }
    ],
    province: [
        {
            required: true,
            message: '请输入收货人所在省',
            trigger: ['blur']
        }
    ],
    city: [
        {
            required: true,
            message: '请输入收货人所在市',
            trigger: ['blur']
        }
    ],
    cityId: [
        {
            required: true,
            message: '请输入城市id',
            trigger: ['blur']
        }
    ],
    district: [
        {
            required: true,
            message: '请输入收货人所在区',
            trigger: ['blur']
        }
    ],
    detail: [
        {
            required: true,
            message: '请输入收货人详细地址',
            trigger: ['blur']
        }
    ],
    isDefault: [
        {
            required: true,
            message: '请选择是否默认',
            trigger: ['blur']
        }
    ]
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await addressEdit(data) : await addressAdd(data)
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
    const data = await addressDetail({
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
