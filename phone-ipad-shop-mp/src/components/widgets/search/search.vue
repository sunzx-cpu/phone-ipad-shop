<template>
    <view style="background-color: #FFF;display: flex;flex-direction: row;justify-content: space-between;align-items: center;">
    	<view style="width: 80%;">
    		<navigator url="/pages/goods/goods" class="search px-[24rpx] py-[14rpx] bg-white" hover-class="none">
    			<u-search placeholder="请输入关键词搜索" disabled :show-action="false"></u-search>
    		</navigator>
    	</view>
    
    	<view style="width: 20%;">
    		<navigator url="/pages/coupon/coupon" class="search px-[24rpx] py-[14rpx] bg-white" hover-class="none">
    			<view style="display: flex;flex-direction: column;justify-content: center;align-items: center;">
    				<view><u-icon name="coupon-fill" color="#ff4133" size="50"></u-icon></view>
    				<view style="color: #ff4133;"><text>领券</text></view>
    			</view>
    		</navigator>
    	</view>
    </view>
</template>

<script setup lang="ts"></script>

<style></style>
