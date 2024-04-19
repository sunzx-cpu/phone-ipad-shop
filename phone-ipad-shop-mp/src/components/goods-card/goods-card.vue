<template>
    <navigator :url="`/pages/goods_detail/goods_detail?id=${goodsId}`">
        <view class="news-card flex bg-white px-[20rpx] py-[32rpx]">
            <view class="mr-[20rpx]" v-if="item.image">
                <u-image :src="item.image" width="240" height="180"></u-image>
            </view>
            <view class="news-card-content flex flex-col justify-between flex-1">
                <view class="news-card-content-title text-lg font-medium">{{ item.goodsName }}</view>
                <view class="news-card-content-intro text-gray-400 text-sm mt-[16rpx]">{{
                    item.intro
                }}</view>

                <view class="text-muted text-xs w-full flex justify-between mt-[12rpx]">
                    <view>{{ item.createTime }}</view>
                </view>
            </view>
        </view>
    </navigator>
</template>

<script lang="ts" setup>
import { ref } from 'vue'

const props = withDefaults(
    defineProps<{
        item: any
        goodsId: number
    }>(),
    {
        item: {},
        goodsId: ''
    }
)
</script>

<style lang="scss" scoped>
.news-card {
    border-bottom: 1px solid #f8f8f8;
    &-content {
        &-title {
            -webkit-line-clamp: 2;
            overflow: hidden;
            word-break: break-all;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-box-orient: vertical;
        }
        &-intro {
            -webkit-line-clamp: 1;
            overflow: hidden;
            word-break: break-all;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-box-orient: vertical;
        }
    }
}
</style>
