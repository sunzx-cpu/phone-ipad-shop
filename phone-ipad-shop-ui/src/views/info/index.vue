<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="商品订单号" prop="orderNo">
                    <el-input class="w-[280px]" v-model="queryParams.orderNo" />
                </el-form-item>
                <el-form-item label="商品名称" prop="goodsName">
                    <el-input class="w-[280px]" v-model="queryParams.goodsName" />
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="resetPage">查询</el-button>
                    <el-button @click="resetParams">重置</el-button>
                </el-form-item>
            </el-form>
        </el-card>
        <el-card class="!border-none mt-4" shadow="never">
            <div>
                <el-button v-perms="['info:add']" type="primary" @click="handleAdd()">
                    <template #icon>
                        <icon name="el-icon-Plus" />
                    </template>
                    新增
                </el-button>
            </div>
            <el-table
                class="mt-4"
                size="large"
                v-loading="pager.loading"
                :data="pager.lists"
            >
                <el-table-column label="商品订单号" prop="orderNo" min-width="100" />
                <el-table-column label="商品名称" prop="goodsName" min-width="100" />
                <el-table-column label="商品图片" prop="image" min-width="100">
                    <template #default="{ row }">
                        <image-contain
                            :width="40"
                            :height="40"
                            :src="row.image"
                            :preview-src-list="[row.image]"
                            preview-teleported
                            hide-on-click-modal
                        />
                    </template>
                </el-table-column>
                <el-table-column label="商品价格" prop="price" min-width="100" />
                <el-table-column label="购买数量" prop="payNum" min-width="100" />
                <el-table-column label="是否评价，0-未评价，1-已评价" prop="isReply" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.is_reply" :value="row.isReply" />
                    </template>
                </el-table-column>
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="操作" width="120" fixed="right">
                    <template #default="{ row }">
                        <el-button
                            v-perms="['info:edit']"
                            type="primary"
                            link
                            @click="handleEdit(row)"
                        >
                            编辑
                        </el-button>
                        <el-button
                            v-perms="['info:del']"
                            type="danger"
                            link
                            @click="handleDelete(row.id)"
                        >
                            删除
                        </el-button>
                    </template>
                </el-table-column>
            </el-table>
            <div class="flex justify-end mt-4">
                <pagination v-model="pager" @change="getLists" />
            </div>
        </el-card>
        <edit-popup
            v-if="showEdit"
            ref="editRef"
            :dict-data="dictData"
            @success="getLists"
            @close="showEdit = false"
        />
    </div>
</template>
<script lang="ts" setup name="info">
import { infoDelete, infoLists } from '@/api/info'
import { useDictData } from '@/hooks/useDictOptions'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import EditPopup from './edit.vue'
const editRef = shallowRef<InstanceType<typeof EditPopup>>()
const showEdit = ref(false)
const queryParams = reactive({
    orderNo: '',
    goodsName: '',
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: infoLists,
    params: queryParams
})

const { dictData } = useDictData<{
    is_reply: any[]
}>(['is_reply'])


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
    await infoDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

getLists()
</script>
