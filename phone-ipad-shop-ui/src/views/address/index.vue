<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="收货人姓名" prop="realName">
                    <el-input class="w-[280px]" v-model="queryParams.realName" />
                </el-form-item>
                <el-form-item label="收货人电话" prop="phone">
                    <el-input class="w-[280px]" v-model="queryParams.phone" />
                </el-form-item>
                <el-form-item label="是否默认" prop="isDefault">
                    <el-select v-model="queryParams.isDefault" class="w-[280px]" clearable>
                        <el-option label="全部" value="" />
                        <el-option v-for="(item, index) in dictData.is_default" :key="index" :label="item.name"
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
            <!-- <div>
                <el-button v-perms="['address:add']" type="primary" @click="handleAdd()">
                    <template #icon>
                        <icon name="el-icon-Plus" />
                    </template>
                    新增
                </el-button>
            </div> -->
            <el-table class="mt-4" size="large" v-loading="pager.loading" :data="pager.lists">
                <el-table-column label="用户ID" prop="userId" min-width="100" />
                <el-table-column label="收货人姓名" prop="realName" min-width="100" />
                <el-table-column label="收货人电话" prop="phone" min-width="100" />
                <el-table-column label="收货人所在省" prop="province" min-width="100" />
                <el-table-column label="收货人所在市" prop="city" min-width="100" />
                <el-table-column label="城市id" prop="cityId" min-width="100" />
                <el-table-column label="收货人所在区" prop="district" min-width="100" />
                <el-table-column label="收货人详细地址" prop="detail" min-width="100" />
                <el-table-column label="邮编" prop="postCode" min-width="100" />
                <el-table-column label="是否默认" prop="isDefault" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.is_default" :value="row.isDefault" />
                    </template>
                </el-table-column>
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="操作" width="120" fixed="right">
                    <template #default="{ row }">
                        <!-- <el-button v-perms="['address:edit']" type="primary" link @click="handleEdit(row)">
                            编辑
                        </el-button> -->
                        <el-button v-perms="['address:del']" type="danger" link @click="handleDelete(row.id)">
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
<script lang="ts" setup name="address">
import { addressDelete, addressLists } from '@/api/address'
import { useDictData } from '@/hooks/useDictOptions'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import EditPopup from './edit.vue'
const editRef = shallowRef<InstanceType<typeof EditPopup>>()
const showEdit = ref(false)
const queryParams = reactive({
    realName: '',
    phone: '',
    isDefault: ''
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: addressLists,
    params: queryParams
})

const { dictData } = useDictData<{
    is_default: any[]
}>(['is_default'])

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
    await addressDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

getLists()
</script>
