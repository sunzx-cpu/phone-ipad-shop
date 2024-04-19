<template>
	<view>
		<u-swipe-action :show="show" :index="index" v-for="(res, index) in siteList" :key="res.id"
			@click="deleteAddress" @open="open" :options="options">
			<view class="item" @click.stop="selectAddress(res)">
				<view class="top">
					<view class="name">{{ res.realName }}</view>
					<view class="phone">{{ res.phone }}</view>
					<view class="tag">
						<text :class="{ red:res.isDefault === '1' }" v-if="res.isDefault === '1'">默认</text>
					</view>
				</view>
				<view class="bottom">
					{{ res.province + res.city + res.district + res.detail }}
					<u-icon name="edit-pen" :size="40" color="#999999" @click.stop="updateAddress(res.id)"></u-icon>
				</view>
			</view>
		</u-swipe-action>
		<view class="mt-[60rpx] mx-[26rpx]">
			<u-button type="primary" shape="circle" hover-class="none" :custom-style="customStyle" @click="toAddSite">
				<u-icon name="plus" color="#ffffff" class="icon" :size="30"></u-icon>新建收货地址
			</u-button>
		</view>
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { getUserAddressList, deleteUserAddress } from '@/api/shop'

	const customStyle = reactive<any>({
		backgroundColor: '#eb766e',
		color: '#FFF'
	})
	const siteList = ref<any>([])
	const orderInfo = ref<any>({})
	const show = ref<any>(false)
	const options = reactive<any>([
		{
			text: '删除',
			style: {
				backgroundColor: '#dd524d'
			}
		}
	]
	)

	const getData = async () => {
		siteList.value = await getUserAddressList()
	}

	const toAddSite = async () => {
		uni.navigateTo({
			url: '/pages/address/addSite?orderInfo=' + JSON.stringify(orderInfo.value)
		});
	}

	const updateAddress = async (id : number) => {
		uni.navigateTo({
			url: '/pages/address/addSite?id=' + id + '&orderInfo=' + JSON.stringify(orderInfo.value)
		});
	}

	const selectAddress = async (userAddress : any) => {
		orderInfo.value.deliveryAddress = userAddress.province + userAddress.city + userAddress.district + userAddress.detail
		orderInfo.value.deliveryName = userAddress.realName
		orderInfo.value.deliveryPhone = userAddress.phone
		uni.navigateTo({
			url: '/pages/order/previewOrder?orderInfo=' + JSON.stringify(orderInfo.value)
		});
	}

	const deleteAddress = async (index, index1) => {
		if (index1 == 0) {
			const id = siteList.value[index].id
			await deleteUserAddress({ id })
			uni.$u.toast('操作成功')
			getData()
		}
	}

	// 如果打开一个的时候，不需要关闭其他，则无需实现本方法
	const open = async (index) => {
		// 先将正在被操作的swipeAction标记为打开状态，否则由于props的特性限制，
		// 原本为'false'，再次设置为'false'会无效
		siteList.value[index].show = true;
		siteList.value.map((val, idx) => {
			if (index != idx) siteList.value[idx].show = false;
		})
	}

	onLoad((options : any) => {
		if (options.orderInfo) {
			orderInfo.value = reactive(JSON.parse(options.orderInfo))
		}
		getData();
	})
</script>

<style lang="scss" scoped>
	.item {
		padding: 40rpx 20rpx;
		background-color: #FFF;

		.top {
			display: flex;
			font-weight: bold;
			font-size: 34rpx;

			.phone {
				margin-left: 60rpx;
			}

			.tag {
				display: flex;
				font-weight: normal;
				align-items: center;

				text {
					display: block;
					width: 60rpx;
					height: 34rpx;
					line-height: 34rpx;
					color: #ffffff;
					font-size: 20rpx;
					border-radius: 6rpx;
					text-align: center;
					margin-left: 30rpx;
					background-color: rgb(49, 145, 253);
				}

				.red {
					background-color: #eb766e
				}
			}
		}

		.bottom {
			display: flex;
			margin-top: 20rpx;
			font-size: 28rpx;
			justify-content: space-between;
			color: #999999;
		}
	}

	.addSite {
		display: flex;
		align-items: center;
		width: 500rpx;
		line-height: 80rpx;
		position: fixed;
		bottom: 40rpx;
		background-color: #eb766e;
		border-radius: 60rpx;
		font-size: 30rpx;

		.add {
			display: flex;
			align-items: center;
			color: #ffffff;

			.icon {
				margin-right: 10rpx;
			}
		}
	}
</style>