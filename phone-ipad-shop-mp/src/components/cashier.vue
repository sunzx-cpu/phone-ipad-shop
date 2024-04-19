<template>
	<view class="banner-wrapper" v-if="cartList.length > 0">
		<view class="banner">
			<view class="num" @click="toCart">
				<view style="width: 25px;position: relative">
					<u-icon name="shopping-cart-fill" color="#F00C06" size="50"></u-icon>
					<u-badge type="warning" :count="totalNum" is-center></u-badge>
				</view>
			</view>
			<view class="amount">
				<view>
					<text class="total">预估到手￥</text>{{totalPrice}}
				</view>
			</view>
			<view class="button-base btn" @click="createOrder">
				去结算({{totalNum}})
			</view>

		</view>
	</view>
</template>

<script>
	import {
		getCartList,
		previewOrder
	} from '@/api/shop'

	export default {
		props: ['cartList'],
		watch: {
			cartList: {
				handler(newVal, oldVal) {
					let price = 0
					newVal.forEach((item) => {
						price += (item.cprice || item.price) * item.cartNum
					})
					this.totalPrice = parseFloat(price).toFixed(2)
					this.totalNum = newVal.length
				},
				deep: true
			}
		},
		data() {
			return {
				totalPrice: 0,
				totalNum: 0
			}
		},
		methods: {
			init() {
				let price = 0
				this.cartList.forEach((item) => {
					price += (item.cprice || item.price) * item.cartNum
				})
				this.totalPrice = parseFloat(price).toFixed(2)
				this.totalNum = this.cartList.length
			},
			// 跳转购物车
			toCart() {
				uni.navigateTo({
					url: '/pages/cart/cart'
				})
			},
			createOrder() {
				let orderInfos = []
				this.cartList.forEach(c => {
					let params = {
						goodsId: c.goodsId,
						goodsName: c.goodsName,
						image: c.image,
						price: parseFloat((c.cprice || c.price)).toFixed(2),
						payNum: c.cartNum,
					}
					orderInfos.push(params)
				})
				// 预下单
				previewOrder({
					orderInfos: orderInfos
				}).then(res => {
					uni.navigateTo({
						url: '/pages/order/previewOrder?orderInfo=' + JSON.stringify(res)
					})
				})
			}
		},
		mounted() {
			this.init();
		}
	}
</script>

<style lang='scss'>
	.banner-wrapper {
		z-index: 88;
		position: fixed;
		bottom: var(--window-bottom);
		width: 100%;
	}

	.banner-detail {
		position: fixed;
		left: 0;
		bottom: calc(var(--window-bottom) + 120upx);
		background: #fff;
		width: 100%;
		height: 340upx;
		padding: 10upx 40upx 40upx 40upx;

		.item {
			display: flex;
			margin: 40upx 0;
		}

		.name {
			margin-right: auto;
			font-size: $font-base;
			font-weight: bold;
		}

		.value {
			color: $base-color;
			font-size: $font-lg;

			&::before {
				content: '￥';
				font-size: $font-sm;
			}
		}

		.minus-name {
			background: $uni-color-primary;
			color: #fff;
			font-size: $font-sm;
			padding: 6upx;
			margin-right: 10upx;
		}

		.minus-value {
			color: $font-color-dark;
			font-size: $font-lg;

			&::before {
				content: '-￥';
				font-size: $font-sm;
			}
		}
	}

	.show {
		animation: slideContentUp 0.3s linear both;
	}

	.hide {
		animation: slideContentDown 0.3s linear both;
	}

	@keyframes slideContentUp {
		from {
			height: 0;
		}

		to {
			height: 340upx;
		}
	}

	@keyframes slideContentDown {
		from {
			height: 340upx;
		}

		to {
			height: 0;
		}
	}

	.banner {

		display: flex;
		flex-direction: row;
		justify-content: flex-end;
		align-items: center;
		height: 120upx;
		padding: 0 30upx;
		background: #fff;
		opacity: 0.9;
		border-radius: 5px 5px 0 0;

		.num {
			flex: 1;
			width: 60%;
			color: $base-color;
			font-size: $font-lg;
			margin-right: auto;

			.badge {
				position: absolute;
				top: 0.9em;
				left: 4em;
				background: $uni-color-warning;
				color: #fff;
				border-radius: 200upx;
				height: 40upx;
				line-height: 40upx;
				font-size: 24upx;
				padding: 0;
				text-align: center;
			}
		}

		.amount {
			display: flex;
			flex-direction: column;
			align-items: flex-end;
			justify-content: center;
			flex: 2;
			width: 60%;
			color: $base-color;
			font-size: $font-lg+8upx;
			font-weight: bold;
			padding-right: 40upx;
			height: 30upx;
			line-height: 30upx;

			.total {
				color: $font-color-base;
				font-size: $font-base;
			}

			.deduct {
				font-weight: normal;
				color: $base-color;
				font-size: $font-sm;
			}
		}

		.btn {
			width: 240upx;
			font-size: $font-lg+4upx;
		}
	}
</style>