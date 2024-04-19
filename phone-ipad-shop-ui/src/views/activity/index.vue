<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="名称" prop="name">
                    <el-input class="w-[280px]" v-model="queryParams.name" />
                </el-form-item>
                <el-form-item label="活动是否结束" prop="endFlag">
                    <el-select v-model="queryParams.endFlag" class="w-[280px]" clearable>
                        <el-option label="全部" value="" />
                        <el-option v-for="(item, index) in dictData.is_hot" :key="index" :label="item.name"
                            :value="item.value" />
                    </el-select>
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" @click="resetPage">查询</el-button>
                    <el-button @click="resetParams">重置</el-button>
                </el-form-item>
            </el-form>
        </el-card>
        <el-card class="!border-none mt-4" shadow="never">
            <div>
                <el-button v-perms="['activity:add']" type="primary" @click="handleAdd()">
                    <template #icon>
                        <icon name="el-icon-Plus" />
                    </template>
                    新增
                </el-button>
            </div>
            <el-table class="mt-4" size="large" v-loading="pager.loading" :data="pager.lists">
                <el-table-column label="商品id" prop="goodsId" min-width="100" />
                <el-table-column label="名称" prop="name" min-width="100" />
                <el-table-column label="开始时间" prop="startTime" min-width="100" />
                <el-table-column label="结束时间" prop="endTime" min-width="100" />
                <el-table-column label="活动是否结束" prop="endFlag" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.is_hot" :value="row.endFlag" />
                    </template>
                </el-table-column>
                <el-table-column label="限购数量" prop="limitBuy" min-width="100" />
                <el-table-column label="促销价格" prop="cprice" min-width="100" />
                <el-table-column label="排序" prop="sort" min-width="100" />
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="更新时间" prop="updateTime" min-width="100" />
                <el-table-column label="操作" width="120" fixed="right">
                    <template #default="{ row }">
                        <el-button v-perms="['activity:edit']" type="primary" link @click="handleEdit(row)">
                            编辑
                        </el-button>
                        <el-button v-perms="['activity:del']" type="danger" link @click="handleDelete(row.id)">
                            删除
                        </el-button>
                    </template>
                </el-table-column>
            </el-table>
            <div class="flex justify-end mt-4">
                <pagination v-model="pager" @change="getLists" />
            </div>
        </el-card>
        <edit-popup v-if="showEdit" ref="editRef" :dict-data="dictData" @success="getLists" @close="showEdit = false" />
    </div>
</template>
<script lang="ts" setup name="activity">
import { activityDelete, activityLists } from '@/api/activity'
import { useDictData } from '@/hooks/useDictOptions'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import EditPopup from './edit.vue'
const editRef = shallowRef<InstanceType<typeof EditPopup>>()
const showEdit = ref(false)
const queryParams = reactive({
    goodsId: '',
    name: '',
    startTime: '',
    endTime: '',
    endFlag: '',
    sort: ''
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: activityLists,
    params: queryParams
})

const { dictData } = useDictData<{
    is_hot: any[]
}>(['is_hot'])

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
    await activityDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

getLists()
</script>
