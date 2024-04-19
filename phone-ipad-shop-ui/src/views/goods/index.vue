<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="名称" prop="goodsName">
                    <el-input class="w-[280px]" v-model="queryParams.goodsName" />
                </el-form-item>
                <el-form-item label="是否上架" prop="isOnSale">
                    <el-select v-model="queryParams.isOnSale" class="w-[280px]" clearable>
                        <el-option label="全部" value="" />
                        <el-option v-for="(item, index) in dictData.is_on_sale" :key="index" :label="item.name"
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
                <el-button v-perms="['goods:add']" type="primary" @click="handleAdd()">
                    <template #icon>
                        <icon name="el-icon-Plus" />
                    </template>
                    新增
                </el-button>
            </div>
            <el-table class="mt-4" size="large" v-loading="pager.loading" :data="pager.lists">
                <el-table-column label="名称" prop="goodsName" min-width="100" />
                <el-table-column label="商品图片" prop="image" min-width="100">
                    <template #default="{ row }">
                        <image-contain :width="40" :height="40" :src="row.image" :preview-src-list="[row.image]"
                            preview-teleported hide-on-click-modal />
                    </template>
                </el-table-column>
                <el-table-column label="商品简介" prop="descript" min-width="100" />
                <el-table-column label="分类名称" prop="categoryName" min-width="100" />
                <el-table-column label="商品价格" prop="price" min-width="100" />
                <el-table-column label="销量" prop="sales" min-width="100" />
                <el-table-column label="库存" prop="stock" min-width="100" />
                <el-table-column label="排序" prop="sort" min-width="100" />
                <el-table-column label="是否上架" prop="isOnSale" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.is_on_sale" :value="row.isOnSale" />
                    </template>
                </el-table-column>
                <el-table-column label="是否热门" prop="isHot" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.is_hot" :value="row.isHot" />
                    </template>
                </el-table-column>
                <el-table-column label="审核状态" prop="verifyStatus" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.verify_status" :value="row.verifyStatus" />
                    </template>
                </el-table-column>
                <el-table-column label="规格" prop="specType" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.spec_type" :value="row.specType" />
                    </template>
                </el-table-column>
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="操作" width="120" fixed="right">
                    <template #default="{ row }">
                        <el-button v-perms="['goods:edit']" type="primary" link @click="handleEdit(row)">
                            编辑
                        </el-button>
                        <el-button v-perms="['goods:del']" type="danger" link @click="handleDelete(row.id)">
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
<script lang="ts" setup name="goods">
import { goodsDelete, goodsLists } from '@/api/goods'
import { useDictData } from '@/hooks/useDictOptions'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import EditPopup from './edit.vue'
const editRef = shallowRef<InstanceType<typeof EditPopup>>()
const showEdit = ref(false)
const queryParams = reactive({
    goodsName: '',
    categoryId: '',
    isOnSale: ''
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: goodsLists,
    params: queryParams
})

const { dictData } = useDictData<{
    is_on_sale: any[]
    is_hot: any[]
    verify_status: any[]
    spec_type: any[]
}>(['is_on_sale', 'is_hot', 'verify_status', 'spec_type'])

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
    await goodsDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

getLists()
</script>
