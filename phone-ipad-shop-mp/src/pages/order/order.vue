<template>
	<view class="content">
		<view class="me-head">
			<u-sticky bgColor="#fff">
				<u-tabs :list="allList" active-color="#ff4133" v-model="tabsIndex" @change="tabClick"></u-tabs>
			</u-sticky>
		</view>
		<view class="me-center">
			<z-paging ref="paging" v-model="orderList" @query="queryList" use-page-scroll>
				<view class="list-tab">
					<view class="item-ul" v-for="(item, index) in orderList" :key="index">
						<view class="item-li">
							<view class="item-top">
								<view>
									<text>订单编号：</text>
									<text>{{item.orderNo}}</text>
								</view>
								<view class="pay-type">
									<text>{{allList[item.status + 1].name}}</text>
								</view>
							</view>
							<u-line dashed></u-line>
							<view class="item-content" v-for="(item1, index1) in orderList[index].orderInfos"
								:key="index1">
								<view class="item-left">
									<u-image :src="item1.image" :fade="true" radius="5" width="70" height="70"
										duration="450"></u-image>
								</view>
								<view class="item-right" @click="goDetail(item1)">
									<view class="item-right-v1">
										<text class="item-title">{{item1.goodsName}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">订单地址：{{item.deliveryAddress}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">下单时间：{{item.createTime}}</text>
									</view>
									<view class="item-right-v2">
										<view class="v2-fh">￥<text class="v2-price">{{item1.price}}</text></view>
										<view class="v2-num"> x {{item1.payNum}}</view>
									</view>
								</view>
							</view>

							<u-line dashed></u-line>
							<view class="item-btom" v-if="item.status===1||item.status===2||item.status===3">
								<view @click="applyRefund(item)">
									<view class="item-btom-btn">申请退款</view>
								</view>
							</view>

							<view class="item-btom" v-if="item.status == 0">
								<view @click="cancelClick(item)">
									<view class="item-btom-btn">取消</view>
								</view>
								<view @click="payClick(item)">
									<view class="item-btom-btn pay">支付</view>
								</view>
							</view>

							<view class="item-btom" v-if="item.status == 2">
								<view @click="receiveClick(item)">
									<view class="item-btom-btn receive">确认收货</view>
								</view>
							</view>
							
							<view class="item-btom" v-if="item.status == 6">
								<view @click="cancelClick(item)">
									<view class="item-btom-btn">取消申请</view>
								</view>
							</view>

							<view class="item-btom" v-if="item.status == 3">
								<view class="item-btom-btn evaluate" @click="evaluateClick(item)">评价</view>
							</view>
							
							<view class="item-btom" v-if="item.status == 4">
								<view class="item-btom-btn evaluate" @click="deleteClick(item)">删除订单</view>
							</view>
						</view>
					</view>
				</view>
			</z-paging>
		</view>
		<tabbar />
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref, shallowRef } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { getOrderList, cancelOrder, receiveOrder, deleteOrder } from '@/api/shop'

	const tabsIndex = ref<any>(0)
	const paging = shallowRef<any>(null)
	const allList = ref<any>([
		{ tabId: -1, name: '全部订单' },
		{ tabId: 0, name: '待付款' },
		{ tabId: 1, name: '待发货' },
		{ tabId: 2, name: '待收货' },
		{ tabId: 3, name: '待评价' },
		{ tabId: 4, name: '已完成' },
		{ tabId: 5, name: '已取消' },
		{ tabId: 6, name: '退款/售后' },
	])
	const orderList = ref<any>([])

	onLoad((options : any) => {
		tabsIndex.value = options.status
	})

	const queryList = async (pageNo : number, pageSize : number) => {
		try {
			const { lists } = await getOrderList({
				status: !tabsIndex.value ? '' : (tabsIndex.value - 1),
				pageNo: pageNo,
				pageSize: pageSize
			})
			paging.value.complete(lists)
		} catch (error) {
			paging.value.complete(false)
		}
	}

	function tabClick(index) {
		tabsIndex.value = index
		paging.value.reload()
	}

	function getStatusClass(status) {
		return {
			'status-0': status == 0,
			'status-1': status == 1,
			'status-2': status == 2,
			'status-3': status == 3,
			'status-4': status == 4,
			'status-5': status == 5,
		};
	}

	// 取消
	function cancelClick(order) {
		uni.showModal({
			title: '温馨提示',
			content: '确定要取消该订单吗？',
			cancelText: '取消',
			confirmText: '确定',
			success: (res => {
				if (res.confirm) {
					cancelOrder({ id: order.id })
					uni.$u.toast('订单已取消')
					tabsIndex.value = 0
					paging.value.reload()
				}
			})
		})
	}

	// 支付
	function payClick(order) {
		uni.navigateTo({
			url: '/pages/cashier_desk/cashier_desk?orderInfo=' + JSON.stringify(order)
		})
	}

	// 确认收货
	function receiveClick(order) {
		uni.showModal({
			title: '温馨提示',
			content: '是否确认收货？',
			cancelText: '取消',
			confirmText: '确定',
			success: (res => {
				if (res.confirm) {
					receiveOrder({ id: order.id })
					uni.$u.toast('已确认收货')
					tabsIndex.value = 0
					paging.value.reload()
				}
			})
		})
	}

	// 评价
	function evaluateClick(order) {
		uni.navigateTo({
			url: '/pages/order/orderEvaluate?orderInfo=' + JSON.stringify(order)
		});
	}

	// 详情
	function goDetail(goods) {

	}

	// 退款
	function applyRefund(orderInfo) {
		uni.showModal({
			confirmColor: '#ff4133',
			content: '发起退款前请与客服仔细沟通, 达成一致后再发起退款申请, 是否继续申请退款？',
			success: (e) => {
				if (e.confirm) {
					uni.navigateTo({
						url: '/pages/aftersale/index?orderInfo=' + JSON.stringify(orderInfo)
					})
				}
			}
		})
	}
	
	function deleteClick(order) {
		uni.showModal({
			title: '温馨提示',
			content: '是否确认删除订单？',
			cancelText: '取消',
			confirmText: '确定',
			success: (res => {
				if (res.confirm) {
					deleteOrder({ id: order.id })
					uni.$u.toast('已删除订单')
					tabsIndex.value = 0
					paging.value.reload()
				}
			})
		})
	}
</script>
<style scoped lang="scss">
	page {
		text-align: center;
		background-color: #F7F8FA;
	}

	.content {
		display: flex;
		flex-direction: column;
		height: 100%;
	}

	.me-head {
		width: 100%;
		height: 80upx;
		padding-bottom: 20upx;
	}

	.me-center {
		flex: 1;
		overflow-y: auto;
		width: 100%;
		margin-top: 20upx;

		.pullScrollView {
			display: flex;
			flex-direction: column;
		}

		.list-tab {
			width: 93%;
			margin: 0 auto;

			.item-ul {
				margin-bottom: 20upx;
			}

			.item-ul .item-li {
				background-color: #ffffff;
				border-radius: 15upx;
				box-shadow: 0 0upx 6upx 0upx rgba(0, 0, 150, .2);
			}

			.item-top {
				display: flex;
				justify-content: space-between;
				padding: 20rpx;
				font-size: 28rpx;

				.pay-type {
					font-weight: bold;
				}

				.status-0 {
					color: #ff4133;
				}

				.status-1 {
					color: #ffaa00;
				}

				.status-2 {
					color: #ff5500;
				}

				.status-3 {
					color: #4891d9;
				}

				.status-4 {
					color: #07BCAD;
				}

				.status-5 {
					color: #55557f;
				}
			}

			.item-content {
				display: flex;
				justify-content: center;
				align-items: center;
				padding: 10upx 20upx;
			}

			.item-right {
				flex: 1;
				margin-left: 20upx;

				.item-right-v1 {
					width: 100%;
					padding: 8rpx 0;

					.item-title {
						font-weight: bold;
						display: -webkit-box;
					}
				}

				.induce {
					display: flex;
					align-items: center;

					.rate-text1 {
						font-size: 26rpx;
					}

					.rate-text2 {
						margin-left: 20rpx;
						font-size: 26rpx;
						color: #B9B9B9;
					}
				}

				.item-right-v2 {
					padding: 8rpx 0;
					display: flex;
					justify-content: space-between;
					color: #a3a3a3;
					font-size: 26upx;

					.v2-fh {
						color: #ff5500;
						font-size: 22upx;
					}

					.v2-price {
						color: #ff5500;
						font-weight: bold;
						font-size: 32upx;
					}

					.v2-num {
						font-size: 25upx;
					}
				}
			}

			.item-btom {
				display: flex;
				justify-content: flex-end;
				padding: 20rpx 10upx;
				font-size: 28upx;

				.item-btom-btn {
					padding: 6upx 40upx;
					border: 1px solid #d2d3d4;
					border-radius: 40upx;
					margin-right: 20upx;
					align-items: center;
				}

				.pay {
					background-color: #ff4133;
					border: 1px solid #ff4133;
					color: #ffffff;
				}

				.receive {
					background-color: #ff5500;
					border: 1px solid #ff5500;
					color: #ffffff;
				}

				.evaluate {
					background-color: #4891d9;
					border: 1px solid #4891d9;
					color: #ffffff;
				}
			}
		}
	}
</style>