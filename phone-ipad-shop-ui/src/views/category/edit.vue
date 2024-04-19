<template>
    <div class="edit-popup">
        <popup ref="popupRef" :title="popupTitle" :async="true" width="550px" :clickModalClose="true"
            @confirm="handleSubmit" @close="handleClose">
            <el-form ref="formRef" :model="formData" label-width="84px" :rules="formRules">
                <el-form-item label="名称" prop="name">
                    <el-input v-model="formData.name" placeholder="请输入名称" />
                </el-form-item>
                <el-form-item label="父类别" prop="pid">
                    <el-tree-select class="flex-1" v-model="formData.pid" :data="treeList" clearable node-key="id"
                        :props="{ label: 'name', value: 'id', children: 'children' }" :default-expand-all="true"
                        placeholder="请选择父类别" check-strictly />
                </el-form-item>
                <el-form-item label="顺序" prop="sort">
                    <el-input v-model="formData.sort" placeholder="请输入顺序" />
                </el-form-item>
            </el-form>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import type { FormInstance } from 'element-plus'
import { categoryLists, categoryEdit, categoryAdd, categoryDetail } from '@/api/category'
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
    return mode.value == 'edit' ? '编辑商品分类' : '新增商品分类'
})

const formData = reactive({
    id: '',
    name: '',
    pid: '',
    sort: ''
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
    pid: [
        {
            required: true,
            message: '请输入父类别',
            trigger: ['blur']
        }
    ],
    sort: [
        {
            required: true,
            message: '请输入顺序',
            trigger: ['blur']
        }
    ]
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await categoryEdit(data) : await categoryAdd(data)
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
    const data = await categoryDetail({
        id: row.id
    })
    setFormData(data)
}

const handleClose = () => {
    emit('close')
}

const getLists = async () => {
    const data: any = await categoryLists()
    const item = { id: 0, name: '顶级', children: [] }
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
