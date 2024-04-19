<template>
    <div class="edit-popup">
        <popup ref="popupRef" title="发货" :async="true" width="700px" :clickModalClose="true" @confirm="handleSubmit"
            @close="handleClose" confirmButtonText="确认发货">
            <el-descriptions title="用户信息" :column="2">
                <el-descriptions-item label="用户昵称：">
                    {{ orderInfo.nickName }}
                </el-descriptions-item>
                <el-descriptions-item label="联系电话：">
                    {{ orderInfo.mobile }}
                </el-descriptions-item>
            </el-descriptions>
            <el-divider />
            <el-descriptions class="margin-top" title="收货信息" :column="2">
                <el-descriptions-item label="收货人：">
                    <el-input class="input-inline" v-model="orderInfo.deliveryName" />
                </el-descriptions-item>
                <el-descriptions-item label="收货电话：">
                    <el-input class="input-inline" v-model="orderInfo.deliveryPhone" />
                </el-descriptions-item>
                <el-descriptions-item label="收货地址：">
                    <el-input class="input-inline" v-model="orderInfo.deliveryAddress" />
                </el-descriptions-item>
            </el-descriptions>
            <el-divider />
            <el-descriptions class="margin-top" title="订单信息" :column="2">
                <el-descriptions-item label="订单编号：">{{
                    orderInfo.orderNo
                }}</el-descriptions-item>
                <el-descriptions-item label="商品总数：">{{
                    orderInfo.totalNum
                }}</el-descriptions-item>
                <el-descriptions-item label="商品总价：">{{
                    orderInfo.totalPrice
                }}</el-descriptions-item>
                <el-descriptions-item label="支付时间：">{{
                    orderInfo.payTime
                }}</el-descriptions-item>
                <div v-for="item in orderInfo.orderInfos" :key="item.id">
                    <el-descriptions-item label="商品名称：">{{
                        item.goodsName
                    }}</el-descriptions-item>
                    <el-descriptions-item label="商品图片：">
                        <image-contain :width="40" :height="40" :src="item.image" :preview-src-list="[item.image]"
                            preview-teleported hide-on-click-modal />
                    </el-descriptions-item>
                    <el-descriptions-item label="购买数量：">{{
                        item.payNum
                    }}</el-descriptions-item>
                    <el-descriptions-item label="购买价格：">{{ item.price }}</el-descriptions-item>
                </div>
            </el-descriptions>
        </popup>
    </div>
</template>
<script lang="ts" setup>
import { orderDetail, orderDelivery } from '@/api/order'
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
const popupRef = shallowRef<InstanceType<typeof Popup>>()
const orderInfo = ref({})

const handleSubmit = async () => {
    await orderDelivery(orderInfo.value)
    popupRef.value?.close()
    feedback.msgSuccess('操作成功')
    emit('success')
}

const open = () => {
    popupRef.value?.open()
}

const getDetail = async (row: Record<string, any>) => {
    const data = await orderDetail({
        id: row.id
    })
    orderInfo.value = data
}

const handleClose = () => {
    emit('close')
}

defineExpose({
    open,
    getDetail
})
</script>
<style lang="scss" scoped>
.input-inline {
    display: inline;
}
</style>
