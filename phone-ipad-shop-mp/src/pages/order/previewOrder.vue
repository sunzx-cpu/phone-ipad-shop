<template>
	<view class="page-order-det">
		<view class="top"> </view>
		<view class="body">
			<view class="status">
				<u-icon class="s-img" color="#eb766e" size="45" name="car"></u-icon>
				<view class="main">
					<text class="status-name">订单详情</text>
					<text class="tips">订单正在努力生成中，请耐心等待</text>
				</view>
			</view>
			<view class="goods-info">
				<view class="title"> 商品信息 </view>
				<view class="list">
					<view class="item" v-for="(item, index) in orderInfo.orderInfos" :key="index">
						<image :src="item.image" mode="widthFix" class="preview" />
						<view class="main">
							<view class="info">
								<text class="name">{{ item.goodsName }}</text>
								<text class="size">1件</text>
							</view>
							<view class="price">
								<text class="unit">￥</text>
								<text class="num">{{ item.price }}</text>
							</view>
						</view>
						<view class="buy-num">x{{ item.payNum }}</view>
					</view>
				</view>
				<view class="delivery">
					<text class="label">配送方式</text>
					<text class="value">快递</text>
				</view>
				<view class="discount">
					<text class="name">优惠金额</text>
					<view class="price" @click="toSelectCoupon()">
						<view v-if="couponPrice !== 0">
							-￥<text>{{couponPrice}}</text>
							<u-icon name="arrow-right" size="28"></u-icon>
						</view>
						<view v-else>
							<test>选择优惠券</test>
							<u-icon name="arrow-right" size="28"></u-icon>
						</view>
					</view>
				</view>
				<view class="pay">
					<text class="name">实付款</text>
					<text class="price">￥{{ totalPrice }}</text>
				</view>
			</view>
			<view class="order-info">
				<view class="title">订单信息</view>
				<view class="list">
					<view class="item">
						<text class="label">订单编号</text>
						<text class="value">{{ orderInfo.orderNo }}</text>
					</view>
					<view class="item">
						<text class="label">收货地址</text>
						<text v-if="!deliveryAddress" class="value" @click="addAddress">添加收货地址</text>
						<text v-else class="value" @click="addAddress">{{ deliveryAddress }}</text>
						<u-icon name="arrow-right" size="28"></u-icon>
					</view>
					<u-field v-model="orderInfo.remark" label="备注" placeholder="请填写备注" type="text" label-width="80"
						label-align="right" input-align="right" />
				</view>
			</view>
			<view class="order-pay safe-area-inset-bottom">
				<view class="total">
					<text class="name">合计：</text>
					<text class="price">￥{{ totalPrice }}</text>
				</view>
				<view class="btn">
					<view class="go-pay"><u-button size="mini" :custom-style="customStyle" hover-class="none"
							@click="submitOrder">提交订单</u-button></view>
				</view>
			</view>
		</view>
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref, computed } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { createOrder } from '@/api/shop'
	import { useUserStore } from '@/stores/user'

	const userStore = useUserStore()
	const orderInfo = ref<any>({})
	const orderPrice = ref<any>(0)
	const formData = reactive<any>({
		address: ''
	})
	const customStyle = reactive<any>({
		backgroundColor: '#eb766e',
		color: '#FFF'
	})

	const couponPrice = computed(() => {
		return userStore.couponPrice || 0;
	})

	const deliveryAddress = computed(() => {
		return userStore.deliveryAddress
	})

	const totalPrice = computed(() => {
		orderPrice.value = 0
		if (userStore.couponPrice) {
			orderPrice.value = parseFloat(orderInfo.value.totalPrice - parseInt(userStore.couponPrice)).toFixed(2)
			return orderPrice.value < 0 ? 0 : orderPrice.value
		}
		return orderPrice.value === 0 ? orderInfo.value.totalPrice : parseFloat(orderPrice.value).toFixed(2);
	})

	onLoad((options : any) => {
		userStore.couponPrice = ""
		userStore.couponId = ""
		const data = reactive(JSON.parse(options.orderInfo))
		orderInfo.value = data
	})

	const addAddress = async () => {
		uni.navigateTo({
			url: '/pages/address/select-address?orderInfo=' + JSON.stringify(orderInfo.value)
		})
	}

	const submitOrder = async () => {
		if (!userStore.deliveryAddress) {
			uni.$u.toast('请选择收货地址')
			return
		}
		let param = {...orderInfo.value}
		param.totalPrice = orderPrice.value
		param.deliveryAddress = userStore.deliveryAddress
		param.deliveryName = userStore.deliveryName
		param.deliveryPhone = userStore.deliveryPhone
		param.couponId = userStore.couponId
		const order = await createOrder(param)
		uni.redirectTo({
			url: '/pages/cashier_desk/cashier_desk?orderInfo=' + JSON.stringify(order)
		})
	}

	function toSelectCoupon() {
		uni.navigateTo({
			url: '/pages/coupon/select_coupon?price=' + orderInfo.value.totalPrice
		})
	}
</script>

<style lang="scss">
	page {
		background-color: #f7f7f7;
	}

	.page-order-det {
		position: relative;

		.top {
			width: 100%;
			height: 548rpx;
			background: linear-gradient(180deg, #eb766e 80%, #f7f7f7 100%);
		}

		.body {
			position: absolute;
			top: 20rpx;
			width: 100%;
			padding-bottom: 140rpx;

			.status {
				display: flex;
				align-items: center;
				width: calc(100% - 64rpx);
				margin: 0 32rpx 20rpx 32rpx;
				padding: 20rpx 30rpx;
				box-sizing: border-box;
				background-color: #ffffff;
				border-radius: 8rpx;

				.s-img {
					display: block;
					width: 58rpx;
					height: 58rpx;
					margin-right: 24rpx;
				}

				.status-name {
					display: block;
					font-size: 35rpx;
					font-weight: 500;
					color: #565656;
				}

				.tips {
					font-size: 24rpx;
					font-weight: 400;
					color: #ababab;
				}
			}

			.goods-info {
				width: calc(100% - 64rpx);
				margin: 0 32rpx 20rpx 32rpx;
				padding: 52rpx 30rpx 36rpx 30rpx;
				box-sizing: border-box;
				background-color: #ffffff;
				border-radius: 8rpx;

				.title {
					padding-bottom: 20rpx;
					border-bottom: solid 2rpx #e8e8e8;
					font-size: 32rpx;
					font-weight: 500;
					color: #333333;
				}

				.list {
					margin-bottom: 36rpx;
					border-bottom: solid 2rpx #e8e8e8;

					.item {
						display: flex;
						position: relative;
						padding: 30rpx 0;

						.preview {
							width: 150rpx;
							margin-right: 20rpx;
							flex-shrink: 0;
						}

						.main {
							display: flex;
							flex-direction: column;
							justify-content: space-between;

							.info {
								.name {
									padding-right: 50rpx;
									display: block;
									font-size: 28rpx;
									font-weight: 400;
									color: #333333;
								}

								.size {
									font-size: 24rpx;
									font-weight: 400;
									color: #8e8e8e;
								}
							}

							.price {
								font-size: 32rpx;
								font-weight: bold;
								color: #343434;
							}
						}

						.buy-num {
							position: absolute;
							top: 30rpx;
							right: 0;
							font-size: 28rpx;
							font-weight: 400;
							color: #8e8e8e;
						}
					}
				}

				.delivery {
					display: flex;
					align-items: center;
					margin-bottom: 30rpx;

					.label {
						display: block;
						flex: 1;
						font-size: 28rpx;
						font-weight: 400;
						color: #333333;
					}

					.value {
						font-size: 28rpx;
						font-weight: 400;
						color: #8e8e8e;
					}
				}

				.discount {
					display: flex;
					align-items: center;
					margin-bottom: 38rpx;

					.name {
						flex: 1;
						font-size: 28rpx;
						font-weight: 400;
						color: #333333;
					}

					.price {
						font-size: 28rpx;
						font-weight: 400;
						color: red;
					}
				}

				.pay {
					display: flex;
					justify-content: flex-end;
					align-items: flex-end;

					.name {
						display: block;
						margin-right: 10rpx;
						font-size: 28rpx;
						font-weight: 400;
						color: #343434;
					}

					.price {
						font-size: 36rpx;
						font-weight: 500;
						color: red;
					}
				}
			}

			.order-info {
				width: calc(100% - 64rpx);
				margin: 0 32rpx 20rpx 32rpx;
				padding: 52rpx 30rpx 1rpx 30rpx;
				box-sizing: border-box;
				background-color: #ffffff;
				border-radius: 8rpx;

				.title {
					margin-bottom: 36rpx;
					padding-bottom: 20rpx;
					border-bottom: solid 2rpx #e8e8e8;
					font-size: 36rpx;
					font-weight: 500;
					color: #333333;
				}

				.list {
					.item {
						display: flex;
						justify-content: space-between;
						align-items: center;
						margin-bottom: 40rpx;

						.label {
							font-size: 28rpx;
							font-weight: 400;
							color: #333333;
						}

						.value {
							font-size: 28rpx;
							font-weight: 400;
							color: #8e8e8e;
						}
					}
				}
			}

			.order-pay {
				display: flex;
				align-items: center;
				position: fixed;
				left: 0;
				bottom: 0;
				width: 100%;
				height: 60px;
				padding: 0 32rpx;
				background-color: #ffffff;

				.total {
					display: flex;
					align-items: center;
					flex: 1;

					.name {
						font-size: 24rpx;
						font-weight: 600;
						color: #333333;
					}
				}

				.btn {
					display: flex;

					.cancel {
						margin-right: 16rpx;
					}
				}
			}
		}
	}
</style>