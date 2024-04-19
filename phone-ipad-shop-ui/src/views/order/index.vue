<template>
    <div class="index-lists">
        <el-card class="!border-none" shadow="never">
            <el-form ref="formRef" class="mb-[-16px]" :model="queryParams" :inline="true">
                <el-form-item label="商品订单号" prop="orderNo">
                    <el-input class="w-[280px]" v-model="queryParams.orderNo" />
                </el-form-item>
                <el-form-item label="订单状态" prop="status">
                    <el-select v-model="queryParams.status" class="w-[280px]" clearable>
                        <el-option label="全部" value="" />
                        <el-option
                            v-for="(item, index) in dictData.order_status"
                            :key="index"
                            :label="item.name"
                            :value="item.value"
                        />
                    </el-select>
                </el-form-item>
                <el-form-item label="支付类型" prop="payType">
                    <el-select v-model="queryParams.payType" class="w-[280px]" clearable>
                        <el-option label="全部" value="" />
                        <el-option
                            v-for="(item, index) in dictData.pay_type"
                            :key="index"
                            :label="item.name"
                            :value="item.value"
                        />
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
                <el-button v-perms="['order:add']" type="primary" @click="handleAdd()">
                    <template #icon>
                        <icon name="el-icon-Plus" />
                    </template>
新增
</el-button>
</div> -->
            <el-table class="mt-4" size="large" v-loading="pager.loading" :data="pager.lists">
                <el-table-column label="商品订单号" prop="orderNo" min-width="100" />
                <el-table-column label="订单状态" prop="status" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.order_status" :value="row.status" />
                    </template>
                </el-table-column>
                <el-table-column label="支付类型" prop="payType" min-width="100">
                    <template #default="{ row }">
                        <dict-value :options="dictData.pay_type" :value="row.payType" />
                    </template>
                </el-table-column>
                <el-table-column label="订单商品总数" prop="totalNum" min-width="100" />
                <el-table-column label="订单总价" prop="totalPrice" min-width="100" />
                <el-table-column label="支付时间" prop="payTime" min-width="100" />
                <el-table-column label="取消时间" prop="cancelTime" min-width="100" />
                <el-table-column label="完成时间" prop="finishTime" min-width="100" />
                <el-table-column label="创建时间" prop="createTime" min-width="100" />
                <el-table-column label="操作" width="160" fixed="right">
                    <template #default="{ row }">
                        <el-button
                            type="primary"
                            link
                            @click="handleDelivery(row)"
                            v-if="row.status === 1"
                        >
                            发货
                        </el-button>
                        <el-button
                            type="primary"
                            link
                            @click="handleRefund(row)"
                            v-if="row.status === 6"
                        >
                            退货退款
                        </el-button>
                        <el-button
                            v-perms="['order:del']"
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
        <delivery-popup
            v-if="showDelivery"
            ref="deliveryRef"
            :dict-data="dictData"
            @success="getLists"
            @close="showDelivery = false"
        />
    </div>
</template>
<script lang="ts" setup name="order">
import { orderDelete, orderLists, refundOrder } from '@/api/order'
import { useDictData } from '@/hooks/useDictOptions'
import { usePaging } from '@/hooks/usePaging'
import feedback from '@/utils/feedback'
import DeliveryPopup from './delivery.vue'
const deliveryRef = shallowRef<InstanceType<typeof DeliveryPopup>>()
const showDelivery = ref(false)
const queryParams = reactive({
    orderNo: '',
    status: '',
    payType: ''
})

const { pager, getLists, resetPage, resetParams } = usePaging({
    fetchFun: orderLists,
    params: queryParams
})

const { dictData } = useDictData<{
    order_status: any[]
    pay_type: any[]
}>(['order_status', 'pay_type'])

const handleDelivery = async (data: any) => {
    showDelivery.value = true
    await nextTick()
    deliveryRef.value?.open()
    deliveryRef.value?.getDetail(data)
}

const handleRefund = async (data: any) => {
    await feedback.confirm('确定要退货退款？')
    await refundOrder({ id: data.id })
    feedback.msgSuccess('退货退款成功')
    getLists()
}

const handleDelete = async (id: number) => {
    await feedback.confirm('确定要删除？')
    await orderDelete({ id })
    feedback.msgSuccess('删除成功')
    getLists()
}

getLists()
</script>
