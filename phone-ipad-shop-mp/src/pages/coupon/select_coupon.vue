<template>
	<view class="u-wrap">
		<view class="jingdong" v-for="(item,index) in couponList">
			<view class="left">
				<view class="sum">
					￥
					<text class="num">{{item.price}}</text>
				</view>
				<view class="type">{{item.instr}}</view>
			</view>
			<view class="right">
				<view class="top">
					<view class="title">
						<text class="tag">{{item.tag}}</text>
						<text>{{item.name}}</text>
					</view>
					<view class="bottom">
						<view class="date u-line-1">{{item.startTime.split(" ")[0]}}-{{item.endTime.split(" ")[0]}}
						</view>
						<view class="immediate-use" @click="useCoupon(item)">立即使用</view>
					</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	import {
		myCouponList
	} from '@/api/shop'
	import {
		useUserStore
	} from '@/stores/user'

	const userStore = useUserStore()

	export default {
		data() {
			return {
				couponList: [],
				orderPrice: 0
			}
		},
		onLoad(e) {
			this.orderPrice = e.price
			this.getMyCouponList()
		},
		methods: {
			// 使用优惠券
			useCoupon(item) {
				if (this.orderPrice < item.minPrice) {
					uni.$u.toast('无法使用该优惠券')
					return
				}
				userStore.couponPrice = item.price
				userStore.couponId = item.id
				uni.navigateBack({
					delta: 1
				})
			},
			getMyCouponList() {
				myCouponList().then(res => {
					this.couponList = res
				})
			}
		}
	};
</script>

<style lang="scss">
	page {
		height: 100%;
		background-color: rgb(244, 244, 244);
	}

	.u-wrap {
		padding: 24rpx;
	}

	.jingdong {
		margin-top: 40rpx;
		// width: 700rpx;
		height: auto;
		background-color: #ffffff;
		display: flex;

		.left {
			padding: 0 30rpx;
			background-color: rgb(255, 65, 51);
			text-align: center;
			font-size: 28rpx;
			color: #ffffff;

			.sum {
				margin-top: 10rpx;
				font-weight: bold;
				font-size: 32rpx;

				.num {
					font-size: 70rpx;
				}
			}

			.type {
				margin-bottom: 20rpx;
				font-size: 24rpx;
			}
		}

		.right {
			padding: 20rpx 20rpx 0;
			font-size: 28rpx;

			.top {
				border-bottom: 2rpx dashed $u-border-color;

				.title {
					margin-right: 60rpx;
					line-height: 40rpx;

					.tag {
						padding: 4rpx 20rpx;
						background-color: rgb(255, 65, 51);
						border-radius: 20rpx;
						color: #ffffff;
						font-weight: bold;
						font-size: 24rpx;
						margin-right: 10rpx;
					}
				}

				.bottom {
					display: flex;
					margin-top: 20rpx;
					align-items: center;
					justify-content: space-between;
					margin-bottom: 10rpx;

					.date {
						font-size: 20rpx;
						flex: 1;
					}

					.immediate-use {
						height: auto;
						padding: 0 20rpx;
						font-size: 24rpx;
						border-radius: 40rpx;
						line-height: 40rpx;
						color: rgb(255, 65, 51);
						border: 2rpx solid rgb(255, 65, 51);
						margin-left: 45px;
					}

					.immediate-use-active {
						height: auto;
						padding: 0 20rpx;
						font-size: 24rpx;
						border-radius: 40rpx;
						line-height: 40rpx;
						color: rgb(117, 142, 165);
						border: 2rpx solid rgb(117, 142, 165);
						margin-left: 45px;
					}
				}
			}

			.tips {
				width: 100%;
				line-height: 50rpx;
				display: flex;
				align-items: center;
				justify-content: space-between;
				font-size: 24rpx;

				.transpond {
					margin-right: 10rpx;
				}

				.explain {
					display: flex;
					align-items: center;
				}

				.particulars {
					width: 30rpx;
					height: 30rpx;
					box-sizing: border-box;
					padding-top: 8rpx;
					border-radius: 50%;
					background-color: $u-type-info-disabled;
					text-align: center;
				}
			}
		}
	}
</style>