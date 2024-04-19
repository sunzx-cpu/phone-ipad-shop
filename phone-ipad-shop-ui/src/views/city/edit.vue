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
                <el-form-item label="" prop="id">
                    <el-input v-model="formData.id" placeholder="请输入" />
                </el-form-item>
                <el-form-item label="城市id" prop="cityId">
                    <el-input v-model="formData.cityId" placeholder="请输入城市id" />
                </el-form-item>
                <el-form-item label="省市级别" prop="level">
                    <el-input v-model="formData.level" placeholder="请输入省市级别" />
                </el-form-item>
                <el-form-item label="父级id" prop="parentId">
                    <el-input v-model="formData.parentId" placeholder="请输入父级id" />
                </el-form-item>
                <el-form-item label="区号" prop="areaCode">
                    <el-input v-model="formData.areaCode" placeholder="请输入区号" />
                </el-form-item>
                <el-form-item label="名称" prop="name">
                    <el-input v-model="formData.name" placeholder="请输入名称" />
                </el-form-item>
                <el-form-item label="合并名称" prop="mergerName">
                    <el-input v-model="formData.mergerName" placeholder="请输入合并名称" />
                </el-form-item>
                <el-form-item label="是否展示" prop="isShow">
                    <el-input v-model="formData.isShow" placeholder="请输入是否展示" />
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import { cityLists, cityEdit, cityAdd, cityDetail } from '@/api/city'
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
const mode = ref('add')
const popupTitle = computed(() => {
    return mode.value == 'edit' ? '编辑城市' : '新增城市'
})

const formData = reactive({
    id: '',
    cityId: '',
    level: '',
    parentId: '',
    areaCode: '',
    name: '',
    mergerName: '',
    isShow: '',
})

const formRules = {
    id: [
        {
            required: true,
            message: '请输入',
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
    level: [
        {
            required: true,
            message: '请输入省市级别',
            trigger: ['blur']
        }
    ],
    parentId: [
        {
            required: true,
            message: '请输入父级id',
            trigger: ['blur']
        }
    ],
    areaCode: [
        {
            required: true,
            message: '请输入区号',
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
    mergerName: [
        {
            required: true,
            message: '请输入合并名称',
            trigger: ['blur']
        }
    ],
    isShow: [
        {
            required: true,
            message: '请输入是否展示',
            trigger: ['blur']
        }
    ],
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await cityEdit(data) : await cityAdd(data)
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
    const data = await cityDetail({
        id: row.id
    })
    setFormData(data)
}

const handleClose = () => {
    emit('close')
}

const getLists = async () => {
    const data: any = await cityLists()
    const item = { city_id: 0, name: '顶级', children: [] }
    item.children = data
    treeList.value.push(item)
}

getLists()

defineExpose({
    open,
    setFormData,
    getDetail
})
</script>
