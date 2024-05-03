<template>
	<view class="page">
		<view class="price-count-down">
			<view class="price">
				<text class="min">￥</text>
				<text class="max">{{orderInfo.totalPrice}}</text>
			</view>
			<view class="count-down">
				<view class="title">支付剩余时间</view>
				<view class="count">
					<text class="time">{{hour}}</text>
					<text class="dot">:</text>
					<text class="time">{{min}}</text>
					<text class="dot">:</text>
					<text class="time">{{sec}}</text>
				</view>
			</view>
		</view>
		<!-- 支付方式列表 -->
		<view class="pay-way">
			<view class="pay-list">
				<view class="list" v-for="(item,index) in PayList" @click="onPayWay(item,index)" :key="index">
					<view class="pay-type">
						<image :src="item.icon" mode=""></image>
						<text>{{item.name}}</text>
					</view>
					<view class="check">
						<text class="iconfont" :class="PayWay === index ? 'icon-checked action':'icon-check'"></text>
					</view>
				</view>
			</view>
		</view>
		<view class="pay-submit">
			<view class="submit" @click="showPop(true)">{{PayPirce}}</view>
		</view>

		<u-keyboard default="" ref="uKeyboard" mode="number" :mask="true" :mask-close-able="false" :dot-enabled="false"
			v-model="show" :safe-area-inset-bottom="true" :tooltip="false" @change="onChange" @backspace="onBackspace">
			<view>
				<view class="u-text-center u-padding-20 money">
					<text>{{orderInfo.totalPrice}}</text>
					<text class="u-font-20 u-padding-left-10">元</text>
					<view class="u-padding-10 close" data-flag="false" @tap="showPop(false)">
						<u-icon name="close" color="#333333" size="28"></u-icon>
					</view>
				</view>
				<view class="u-flex u-row-center">
					<u-message-input mode="box" :maxlength="6" :dot-fill="true" v-model="password"
						:disabled-keyboard="true" @finish="finish"></u-message-input>
				</view>
				<view class="u-text-center u-padding-top-10 u-padding-bottom-20 tips">支付键盘</view>
			</view>
		</u-keyboard>
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref } from 'vue'
	import { onLoad, onBackPress } from '@dcloudio/uni-app'
	import { payOrder } from '@/api/shop'

	const orderInfo = ref<any>({})
	const PayList = ref<any>([
		 {
			icon: '/static/images/payment/zfb_pay.png',
			name: '支付宝支付',
			value: 0
		}, {
			icon: '/static/images/payment/wx_pay.png',
			name: '微信支付',
			value: 1
		},
		// {
		// 	icon: '/static/images/payment/ye_pay.png',
		// 	name: '余额支付',
		// 	value: 2
		// },
	])
	const PayWay = ref<any>(0)
	const PayPirce = ref<any>()
	const CountDown = ref<any>(1000)
	const day = ref<any>(0)
	const hour = ref<any>(0)
	const min = ref<any>(0)
	const sec = ref<any>(0)
	const show = ref<any>(false)
	const password = ref<any>("")

	onLoad((options : any) => {
		const data = JSON.parse(options.orderInfo)
		console.log(data)
		orderInfo.value = data
		PayPirce.value = '支付宝￥' + data.totalPrice
		CountDownData();
	})

	onBackPress((options : any) => {
		uni.redirectTo({
			url: '/pages/order/order',
		})
	})

	/**
	 * 支付方式切换点击
	 */
	const onPayWay = async (item : { value : any; name : any; }, index : any) => {
		PayWay.value = item.value;
		PayPirce.value = `${item.name}￥${orderInfo.value.totalPrice}`
	}

	/**
	 * 倒计时
	 */
	const CountDownData = async () => {
		setTimeout(() => {
			CountDown.value--;
			day.value = parseInt(CountDown.value / (24 * 60 * 60))
			hour.value = parseInt(CountDown.value / (60 * 60) % 24);
			min.value = parseInt(CountDown.value / 60 % 60);
			sec.value = parseInt(CountDown.value % 60);
			if (CountDown.value <= 0) {
				return
			}
			CountDownData();
		}, 1000)
	}

	function onChange(val) {
		if (password.value.length < 6) {
			password.value += val;
		}
		if (password.value.length >= 6) {
			pay();
		}
	}

	function onBackspace(e) {
		if (password.value.length > 0) {
			password.value = password.value.substring(0, password.value.length - 1);
		}
	}

	function pay() {
		uni.showLoading({
			title: '支付中'
		})
		payOrder({
			id: orderInfo.value.id,
			payType: PayWay.value
		}).then(() => {
			uni.hideLoading();
			show.value = false;
			uni.showToast({
				icon: 'success',
				title: '支付成功'
			})
			setTimeout(() => {
				uni.redirectTo({
					url: '/pages/order/order',
				})
			}, 1000);
		})

	}

	function showPop(flag : any) {
		password.value = '';
		show.value = flag;
	}

	function finish() {
		console.log(11111)
	}
</script>

<style scoped lang="scss">
	@import '@/styles/FontStyle.css';

	.page {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background-color: #f6f6f6;
	}

	/* 金额倒计时 */
	.price-count-down {
		position: absolute;
		left: 0;
		top: 0;
		width: 100%;
		background-color: #FFFFFF;
		padding: 30rpx 0;

		.price {
			display: flex;
			align-items: center;
			justify-content: center;
			width: 100%;
			height: 80rpx;

			text {
				color: #eb766e;
				font-weight: bold;
			}

			.min {
				font-size: 32rpx;
			}

			.max {
				font-size: 52rpx;
			}
		}

		.count-down {
			display: flex;
			align-items: center;
			justify-content: center;
			width: 100%;
			height: 60rpx;

			.title {
				font-size: 24rpx;
				color: #222222;
			}

			.count {
				display: flex;
				align-items: center;
				margin-left: 20rpx;

				.time {
					padding: 4rpx 4rpx;
					background-color: #EEEEEE;
					font-size: 24rpx;
					color: #222222;
					border-radius: 2rpx;
				}

				.dot {
					margin: 0 10rpx;
					font-size: 24rpx;
					color: #222222;
				}
			}
		}
	}

	/* 支付方式 */
	.pay-way {
		width: 100%;
		background-color: #FFFFFF;
		margin-top: 220rpx;

		.pay-list {
			padding: 0 4%;

			.list {
				display: flex;
				align-items: center;
				justify-content: space-between;
				width: 100%;
				height: 100rpx;
				border-bottom: 2rpx solid #f6f6f6;

				.pay-type {
					display: flex;
					align-items: center;

					image {
						width: 40rpx;
						height: 40rpx;
					}

					text {
						font-size: 28rpx;
						color: #222222;
						margin-left: 20rpx;
					}
				}

				.check {
					display: flex;
					align-items: center;

					text {
						font-size: 42rpx;
						color: #C0C0C0;
					}

					.action {
						color: #eb766e;
					}
				}
			}
		}
	}

	/* 支付提交 */
	.pay-submit {
		position: absolute;
		left: 0;
		bottom: 0;
		display: flex;
		align-items: center;
		justify-content: center;
		width: 100%;
		height: 100rpx;
		background-color: #FFFFFF;

		.submit {
			display: flex;
			align-items: center;
			justify-content: center;
			width: 90%;
			height: 70%;
			background-color: #eb766e;
			color: #FFFFFF;
			border-radius: 100rpx;
			font-size: 26rpx;
		}
	}
	
	.money{
		font-size: 80rpx;
		color: $u-type-warning;
		position: relative;
		
		.close{
			position: absolute;
			top: 20rpx;
			right: 20rpx;
			line-height: 28rpx;
			font-size: 28rpx;
		}
	}
	.tips{
		color:$u-tips-color;
	}
</style>