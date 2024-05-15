<template>
	<view>
		<u-empty margin-top="40" :show="cartList.length === 0" mode="car"></u-empty>
		<muyu-shopCartMod :list="cartList" ref="shopCartModRef" @shopcartmodemits="shopcartmodemits">
			<template #img="imgProps">
				<image :src="imgProps.src" style="width: 150rpx;" mode="widthFix"></image>
			</template>
			<template #title="titleProps">
				<view class="">{{titleProps.title}}</view>
			</template>
			<template #price="priceProps">
				<view style="color:red">￥{{priceProps.price}}</view>
			</template>
		</muyu-shopCartMod>
		<view class="navigation">
			<view class="left">
				<u-checkbox-group>
					<u-checkbox v-model="checked" shape="circle" active-color="#eb766e"
						@change="checkAll">全选</u-checkbox>
				</u-checkbox-group>
			</view>
			<view class="right">
				<view class="total">
					合计：￥<span style="color:red">{{totalPrice}}</span>
				</view>
				<view class="buy btn u-line-1" style="margin-right: 10rpx;" @click="buy">结算</view>
				<view class="del btn u-line-1" @click="delCart">删除</view>
			</view>
		</view>
		<tabbar />
	</view>
</template>

<script lang="ts" setup>
	import { ref } from 'vue'
	import { getCartList, previewOrder, deleteCart } from '@/api/shop'

	const shopCartModRef = ref();
	const cartList = ref<any>([])
	const checked = ref<boolean>(false)
	const totalPrice = ref<number>(0)

	const init = async () => {
		cartList.value = await getCartList()
		const isChecked = cartList.value.map(m => m.checked ? 1 : 0)
		if (isChecked.includes(0)) {
			checked.value = false
		} else {
			checked.value = true
			let price = 0
			cartList.value.forEach((item) => {
				if (item.checked) {
					price += (item.cprice || item.price) * item.cartNum
				}
			})
			totalPrice.value = price
		}
	}

	// 选中全部
	const checkAll = (e) => {
		if (e.value) {
			shopCartModRef.value.checkAll();
			checked.value = false
		} else {
			shopCartModRef.value.deCheckAll();
			checked.value = true
		}
	}

	// 购物车子组件回调
	function shopcartmodemits(e : any) {
		const data = JSON.parse(JSON.stringify(e.list))
		if (data.filter(f => f.checked === true).length !== cartList.value.length) {
			checked.value = false
		} else {
			checked.value = true
		}
		let price = 0
		data.forEach((item) => {
			if (item.checked) {
				price += (item.cprice || item.price) * item.cartNum
			}
		})
		totalPrice.value = price
	}

	// 结算
	const buy = async () => {
		let orderInfos = []
		cartList.value.filter(f => f.checked === true).forEach(c => {
			let params = {
				goodsId: c.goodsId,
				goodsName: c.goodsName,
				image: c.image,
				price: c.cprice || c.price,
				payNum: c.cartNum,
				attrId: c.attrId,
			}
			orderInfos.push(params)
		})
		if (orderInfos.length === 0) {
			uni.$u.toast('请选择商品')
			return
		}
		// 预下单
		const orderInfo = await previewOrder({
			orderInfos: orderInfos
		})
		uni.redirectTo({
			url: '/pages/order/previewOrder?orderInfo=' + JSON.stringify(orderInfo)
		})
	}
	
	// 删除购物车
	const delCart = async () => {
		uni.showModal({
			title: '温馨提示',
			content: '是否确认删除？',
			cancelText: '取消',
			confirmText: '确定',
			success: (async res => {
				if (res.confirm) {
					deleteCart({
						ids: cartList.value.map(m => m.id).join(",")
					})
					uni.$u.toast('删除成功')
					cartList.value = await getCartList()
					const isChecked = cartList.value.map(m => m.checked ? 1 : 0)
					if (isChecked.includes(0)) {
						checked.value = false
					} else {
						checked.value = true
						let price = 0
						cartList.value.forEach((item) => {
							if (item.checked) {
								price += (item.cprice || item.price) * item.cartNum
							}
						})
						totalPrice.value = price
					}
				}
			})
		})
		
	}

	init()
</script>

<style lang="scss" scoped>
	.navigation {
		width: 100%;
		display: flex;
		border: solid 2rpx #f2f2f2;
		background-color: #ffffff;
		padding: 16rpx 0;
		position: fixed;
		bottom: 55px;
		padding-bottom: 0;
		padding-bottom: constant(safe-area-inset-bottom);
		padding-bottom: env(safe-area-inset-bottom);
		justify-content: space-between;

		.left {
			display: flex;
			font-size: 20rpx;
			line-height: 70rpx;
			align-items: center;
			margin-left: 20rpx;
		}

		.right {
			display: flex;
			font-size: 30rpx;
			align-items: center;
			margin-right: 20rpx;

			.total {
				padding-right: 30rpx;
				line-height: 70rpx;
			}

			.btn {
				line-height: 60rpx;
				padding: 0 40rpx;
				border-radius: 36rpx;
				color: #ffffff;
			}

			.buy {
				background-color: #eb766e;
			}
			.del {
				background-color: #ff0000;
			}
		}
	}
</style>