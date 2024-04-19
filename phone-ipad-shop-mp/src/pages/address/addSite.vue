<template>
	<view class="wrap">
		<view class="top">
			<view class="item">
				<view class="left">收货人</view>
				<input v-model="dataForm.realName" type="text" placeholder-class="line" placeholder="请填写收货人姓名" />
			</view>
			<view class="item">
				<view class="left">手机号码</view>
				<input v-model="dataForm.phone" type="text" placeholder-class="line" placeholder="请填写收货人手机号" />
			</view>
			<view class="item" @tap="showRegionPicker">
				<view class="left">所在地区</view>
				<input v-model="dataForm.address" disabled type="text" placeholder-class="line"
					placeholder="省市区县、乡镇等" />
			</view>
			<view class="item address">
				<view class="left">详细地址</view>
				<textarea v-model="dataForm.detail" type="text" placeholder-class="line" placeholder="街道、楼牌等" />
			</view>
		</view>
		<view class="bottom">
			<view class="default">
				<view class="left">
					<view class="set">设置默认地址</view>
					<view class="tips">提醒：每次下单会默认推荐该地址</view>
				</view>
				<view class="right">
					<switch :checked="dataForm.isDefault === '1' ? true : false" color="#eb766e" @change="setDefault" />
				</view>
			</view>
		</view>
		<view class="mt-[60rpx] mx-[26rpx]">
			<u-button type="primary" shape="circle" hover-class="none" :custom-style="customStyle" @click="addAddress">
				添加
			</u-button>
		</view>
		<u-picker mode="region" ref="uPicker" v-model="show" @confirm="confirmRegion" />
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { addUserAddress, getUserAddress } from '@/api/shop'

	const customStyle = reactive<any>({
		backgroundColor: '#eb766e',
		color: '#FFF'
	})
	const show = ref<any>(false)
	const dataForm = reactive<any>({
		realName: '',
		phone: '',
		province: '',
		city: '',
		district: '',
		detail: '',
		isDefault: ''
	})
	const orderInfo = ref<any>({})

	onLoad((options : any) => {
		if (options.id) {
			initUserAddress(options.id)
		}
		if (options.orderInfo) {
			orderInfo.value = reactive(JSON.parse(options.orderInfo))
		}
	})

	const setDefault = async (e) => {
		dataForm.isDefault = e.detail.value ? 1 : 0
	}

	const showRegionPicker = async () => {
		show.value = true;
	}

	const confirmRegion = async (v) => {
		dataForm.address = v.province.name + '-' + v.city.name + '-' + v.area.name
		dataForm.province = v.province.name
		dataForm.city = v.city.name
		dataForm.district = v.area.name
	}

	const addAddress = async () => {
		if (!dataForm.realName) return uni.$u.toast('请填写收货人姓名')
		if (!dataForm.phone) return uni.$u.toast('请填写收货人手机号')
		if (!dataForm.address) return uni.$u.toast('请填写所在地区')
		if (!dataForm.detail) return uni.$u.toast('请填写详细地址')
		await addUserAddress(dataForm)
		uni.$u.toast('操作成功')
		uni.navigateTo({
			url: '/pages/address/address?orderInfo=' + JSON.stringify(orderInfo.value)
		})
	}

	const initUserAddress = async (id : number) => {
		const userAddress = await getUserAddress({ id })
		dataForm.realName = userAddress.realName
		dataForm.phone = userAddress.phone
		dataForm.province = userAddress.province
		dataForm.city = userAddress.city
		dataForm.district = userAddress.district
		dataForm.detail = userAddress.detail
		dataForm.isDefault = userAddress.isDefault
		dataForm.address = userAddress.province + '-' + userAddress.city + '-' + userAddress.district
	}
</script>

<style lang="scss" scoped>
	.line {
		color: $u-light-color;
		font-size: 28rpx;
	}

	.wrap {
		background-color: #f2f2f2;

		.top {
			background-color: #ffffff;
			border-top: solid 2rpx $u-border-color;
			padding: 22rpx;

			.item {
				display: flex;
				font-size: 32rpx;
				line-height: 100rpx;
				align-items: center;
				border-bottom: solid 2rpx $u-border-color;

				.left {
					width: 180rpx;
				}

				input {
					text-align: left;
				}
			}

			.address {
				padding: 20rpx 0;

				textarea {
					// width: 100%;
					height: 150rpx;
					background-color: #f7f7f7;
					line-height: 60rpx;
					margin: 40rpx auto;
					padding: 20rpx;
				}
			}

			.site-clipboard {
				padding-right: 40rpx;

				textarea {
					// width: 100%;
					height: 150rpx;
					background-color: #f7f7f7;
					line-height: 60rpx;
					margin: 40rpx auto;
					padding: 20rpx;
				}

				.clipboard {
					display: flex;
					justify-content: center;
					align-items: center;
					font-size: 26rpx;
					color: $u-tips-color;
					height: 80rpx;

					.icon {
						margin-top: 6rpx;
						margin-left: 10rpx;
					}
				}
			}
		}

		.bottom {
			margin-top: 20rpx;
			padding: 40rpx;
			padding-right: 0;
			background-color: #ffffff;
			font-size: 28rpx;

			.tag {
				display: flex;

				.left {
					width: 160rpx;
				}

				.right {
					display: flex;
					flex-wrap: wrap;

					.tags {
						width: 140rpx;
						padding: 16rpx 8rpx;
						border: solid 2rpx $u-border-color;
						text-align: center;
						border-radius: 50rpx;
						margin: 0 10rpx 20rpx;
						display: flex;
						font-size: 28rpx;
						align-items: center;
						justify-content: center;
						color: $u-content-color;
						line-height: 1;
					}

					.plus {
						//padding: 10rpx 0;
					}
				}
			}

			.default {
				margin-top: 50rpx;
				display: flex;
				justify-content: space-between;
				border-bottom: solid 2rpx $u-border-color;
				line-height: 64rpx;

				.tips {
					font-size: 24rpx;
				}

				.right {}
			}
		}
	}
</style>