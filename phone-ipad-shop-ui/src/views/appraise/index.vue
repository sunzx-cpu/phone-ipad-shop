<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="订单号" prop="orderNo">
                    <el-input class="w-[280px]" v-model="queryParams.orderNo" />
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="resetPage">查询</el-button>
                    <el-button @click="resetParams">重置</el-button>
                </el-form-item>
            </el-form>
        </el-card>
        <el-card class="!border-none mt-4" shadow="never">
            <el-table class="mt-4" size="large" v-loading="pager.loading" :data="pager.lists">
                <el-table-column label="用户ID" prop="userId" min-width="100" />
                <el-table-column label="订单id" prop="orderId" min-width="100" />
                <el-table-column label="订单号" prop="orderNo" min-width="100" />
                <el-table-column label="商品id" prop="goodsId" min-width="100" />
                <el-table-column label="商品分数" prop="goodsScore" min-width="100" />
                <el-table-column label="评论内容" prop="comment" min-width="100" />
                <!-- <el-table-column label="回复内容" prop="replay" min-width="100" /> -->
                <el-table-column label="评论图片" prop="pics" min-width="100">
                    <template #default="{ row }">
                        <image-contain v-if="row.pics" :width="40" :height="40" :src="dealPics(row.pics)[0]"
                            :preview-src-list="dealPics(row.pics)" preview-teleported hide-on-click-modal />
                    </template>
                </el-table-column>
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="操作" width="120" fixed="right">
                    <template #default="{ row }">
                        <!-- <el-button v-perms="['appraise:edit']" type="primary" link @click="handleEdit(row)">
                            编辑
                        </el-button> -->
                        <el-button v-perms="['appraise:del']" type="danger" link @click="handleDelete(row.id)">
                            删除
                        </el-button>
                    </template>
                </el-table-column>
            </el-table>
            <div class="flex justify-end mt-4">
                <pagination v-model="pager" @change="getLists" />
            </div>
        </el-card>
        <edit-popup v-if="showEdit" ref="editRef" @success="getLists" @close="showEdit = false" />
    </div>
</template>
<script lang="ts" setup name="appraise">
import { appraiseDelete, appraiseLists } from '@/api/appraise'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import EditPopup from './edit.vue'
const editRef = shallowRef<InstanceType<typeof EditPopup>>()
const showEdit = ref(false)
const queryParams = reactive({
    orderNo: '',
    comment: ''
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: appraiseLists,
    params: queryParams
})

const handleAdd = async () => {
    showEdit.value = true
    await nextTick()
    editRef.value?.open('add')
}

const handleEdit = async (data: any) => {
    showEdit.value = true
    await nextTick()
    editRef.value?.open('edit')
    editRef.value?.getDetail(data)
}

const handleDelete = async (id: number) => {
    await feedback.confirm('确定要删除？')
    await appraiseDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

function dealPics(pics) {
    return pics.split(',')
}

getLists()
</script>
