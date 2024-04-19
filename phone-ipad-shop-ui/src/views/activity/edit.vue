<template>
    <div class="edit-popup">
        <popup ref="popupRef" :title="popupTitle" :async="true" width="650px" :clickModalClose="true"
            @confirm="handleSubmit" @close="handleClose">
            <el-form ref="formRef" :model="formData" label-width="120px" :rules="formRules">
                <el-form-item label="名称" prop="name">
                    <el-input v-model="formData.name" placeholder="请输入名称" />
                </el-form-item>
                <el-form-item label="选择商品" prop="goodsId">
                    <el-select v-model="formData.goodsId" placeholder="请选择商品">
                        <el-option v-for="(item, index) in goodsOptions" :key="index" :label="item.goodsName"
                            :value="item.id" />
                    </el-select>
                </el-form-item>
                <el-form-item label="开始时间" prop="startTime">
                    <el-date-picker v-model="formData.startTime" type="datetime" format="YYYY-MM-DD HH:mm:ss"
                        value-format="YYYY-MM-DD HH:mm:ss" placeholder="选择开始时间" />
                </el-form-item>
                <el-form-item label="结束时间" prop="endTime">
                    <el-date-picker v-model="formData.endTime" type="datetime" format="YYYY-MM-DD HH:mm:ss"
                        value-format="YYYY-MM-DD HH:mm:ss" placeholder="选择结束时间" />
                </el-form-item>
                <el-form-item label="活动是否结束" prop="endFlag">
                    <el-radio-group v-model="formData.endFlag" placeholder="请选择活动是否结束">
                        <el-radio v-for="(item, index) in dictData.is_hot" :key="index" :label="item.value"
                            :disabled="!item.status">
                            {{ item.name }}
                        </el-radio>
                    </el-radio-group>
                </el-form-item>
                <el-form-item label="限购数量" prop="limitBuy">
                    <el-input v-model="formData.limitBuy" type="number" placeholder="请输入限购数量" />
                </el-form-item>
                <el-form-item label="促销价格" prop="cprice">
                    <el-input v-model="formData.cprice" placeholder="请输入促销价格" />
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
import { activityEdit, activityAdd, activityDetail } from '@/api/activity'
import { goodsLists } from '@/api/goods'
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
    return mode.value == 'edit' ? '编辑商品活动' : '新增商品活动'
})

const goodsOptions = ref([])

const formData = reactive({
    id: '',
    goodsId: '',
    name: '',
    startTime: '',
    endTime: '',
    endFlag: '',
    sort: '',
    limitBuy: '',
    cprice: ''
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
            message: '请输入商品',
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
    ],
    endFlag: [
        {
            required: true,
            message: '请选择活动是否结束（0-否 1-是）',
            trigger: ['blur']
        }
    ],
    sort: [
        {
            required: true,
            message: '请输入排序',
            trigger: ['blur']
        }
    ]
}

const getGoodsList = async () => {
    const data = await goodsLists({
        pageNo: 1,
        pageSize: 60
    })
    goodsOptions.value = data.lists
}

const handleSubmit = async () => {
    await formRef.value?.validate()
    const data: any = { ...formData }
    mode.value == 'edit' ? await activityEdit(data) : await activityAdd(data)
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
    const data = await activityDetail({
        id: row.id
    })
    setFormData(data)
}

const handleClose = () => {
    emit('close')
}

getGoodsList()

defineExpose({
    open,
    setFormData,
    getDetail
})
</script>
