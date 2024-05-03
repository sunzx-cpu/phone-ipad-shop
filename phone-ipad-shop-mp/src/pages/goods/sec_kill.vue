<template>
	<view class="content">
		<view class="group">
			<image src="https://ccmao-b2c.oss-cn-shenzhen.aliyuncs.com/seckill.jpg" mode="aspectFill"></image>
		</view>
		<view class="goods-list">
			<view v-for="(item, index) in secKillGoodsList" :key="index" class="goods-item">
				<view class="product-image-wrapper" @click="navToDetailPage(item)">
					<image class="product-image" v-if="item.image" :src="item.image" mode="widthFix"></image>
					<image class="image-tag" src="/static/images/seckill-price.png" mode="widthFix"></image>
				</view>
				<view class="title">
					<span class="clamp">{{item.goodsName}}</span>
					<view class="countdown">
						<uni-countdown :show-day="false" :day="item.secKillCountDown.days" :hour="item.secKillCountDown.hours"
							:minute="item.secKillCountDown.minutes" :second="item.secKillCountDown.seconds" color="#FFFFFF"
							background-color="#333333" />
					</view>
				</view>
				<view class="desc">
					<span class="left">限购{{item.limitBuy}}份</span>
					<span class="middle" v-if="item.buyNum  > item.stock">即将抢光(仅剩{{item.stock}}份)</span>
					<span class="middle" v-else>{{item.stock}}份可售</span>
					<span class="right">{{item.buyNum}}人已购</span>
				</view>
				<view class="price-box">
					<text class="price">{{item.cprice}}</text>
					<text class="list-price">{{item.price}}</text>
					<span class="button-base" @click="clickAddToCart(item)"
						v-if="item.endFlag === '0' && item.cartNum==0">立即秒杀</span>
					<uni-number-box class="step" v-if="item.endFlag === '0' && item.cartNum>0" :min="0"
						:max="item.limitBuy" v-model="item.cartNum" :isMax="item.cartNum>=item.limitBuy?true:false"
						:isMin="item.cartNum===0" :index="index" @change="numberChange(item)"></uni-number-box>

					<span class="button-base disabled" v-if="item.endFlag === '1'">已结束</span>
				</view>
			</view>
		</view>
		<cashier :cartList="cartList"></cashier>
	</view>
</template>

<script setup lang="ts">
	import { addShopCart, getSecKillsGoodsList, getCartList } from '@/api/shop'
	import { reactive, ref } from 'vue'
	import cashier from "@/components/cashier.vue"
	import { getCountDownTimes } from '@/utils/util'
	import { onLoad } from '@dcloudio/uni-app'

	const secKillGoodsList = ref([]) // 秒杀商品
	const secKillCountDown = ref({}) // 倒计时
	const cartList = ref({})

	onLoad((options : any) => {
		getSecKillGoodsList(options.activityName)
	})

	//首页秒杀
	const getSecKillGoodsList = async (activityName) => {
		const data = await getSecKillsGoodsList({
			name: activityName
		})
		secKillGoodsList.value = data
		//如果有多个同时进行的秒杀活动，使用第一个秒杀活动做为倒计时
		if (secKillGoodsList.value.length > 0) {
			secKillGoodsList.value.forEach(item => {
				let secKillGoods = item;
				var endTimeStr = secKillGoods.endTime;
				var endTime = new Date(Date.parse(endTimeStr));
				var startTimeStr = secKillGoods.startTime;
				var startTime = new Date(Date.parse(startTimeStr));
				var diff = getCountDownTimes(secKillGoods.endTime);
				console.log(diff)
				item.secKillCountDown = {
					days: diff[0],
					hours: diff[1],
					minutes: diff[2],
					seconds: diff[3]
				}
			})

		}
	}

	function clickAddToCart(item) {
		item.cartNum = 1;
		addShopCart({
			goodsId: item.goodsId,
			cartNum: item.cartNum,
			cprice: item.cprice
		}).then(() => {
			uni.$u.toast('添加购物车成功')
			selectCartList()
		})
	}

	//修改购买商品数量
	function numberChange(item) {
		addShopCart({
			goodsId: item.goodsId,
			cartNum: item.cartNum,
			cprice: item.cprice
		}).then(() => {
			uni.$u.toast('添加购物车成功')
			selectCartList()
		})
	}

	function selectCartList() {
		getCartList().then(res => {
			cartList.value = res
		})
	}

	//详情页
	function navToDetailPage(item) {
		let id = item.id;
		uni.navigateTo({
			url: '/pages/goods_detail/goods_detail?id=' + id
		})
	}

	selectCartList()
</script>

<style lang="scss">
	page,
	.content {
		background: $page-color-base;
	}

	.group {
		height: 240px;

		image {
			width: 100%;
		}

		.cate-item {
			display: flex;
			justify-content: center;
			align-items: center;
			height: 100%;
			width: 80upx;
			position: relative;
			font-size: 44upx;

			&:after {
				content: '';
				position: absolute;
				left: 0;
				top: 50%;
				transform: translateY(-50%);
				border-left: 1px solid #ddd;
				width: 0;
				height: 36upx;
			}
		}
	}

	/* 商品列表 */
	.goods-list {
		position: absolute;
		top: 200px;
		left: 0;
		right: 0;
		display: flex;
		flex-wrap: wrap;
		padding: 0 30upx 140upx 0;
		background: linear-gradient(to bottom, #ffffff 0%, #f8f8f8 100%);
		border-radius: 20upx;

		.header {
			width: 100%;
			text-align: center;
			padding: 20upx 0;
			font-size: $font-lg;
			font-color: $font-color-dark;

			image {
				vertical-align: middle;
				height: 60upx;
				width: 60upx;
			}

			text {
				padding-left: 10upx
			}
		}

		.goods-item {
			display: flex;
			flex-direction: column;
			width: 100%;
			padding: 20upx;
			background-color: #fff;
			margin: 10upx 0;
			border-radius: 20upx;

			.title {
				font-size: $font-base;
				color: $font-color-dark;
				line-height: 80upx;
				display: flex;
				align-items: flex-end;

				.clamp {
					margin-right: auto;
				}
			}

			.desc {
				color: $font-color-light;
				font-size: $font-base;
				display: flex;
				padding: 10upx;

				.left {}

				.middle {
					background: $uni-color-success;
					border-radius: 20px;
					width: 400upx;
					text-align: center;
					color: #fff;
					padding: 4upx 0;
					opacity: 0.5;
					margin-left: auto;
					margin-right: auto;
				}

				.right {}
			}

			.price-box {
				display: flex;
				align-items: baseline;
				justify-content: space-between;
				padding: 10upx 10upx 10upx 0;
				font-size: 24upx;
				color: $font-color-light;

				.end {
					background-color: #D6D6D6;
					border-radius: 10upx;
					color: #fff;
					padding: 10upx;
					font-size: $font-base;
				}
			}

			.price {
				font-size: $font-lg;
				color: $uni-color-primary;
				line-height: 1;

				&:before {
					content: '￥';
					font-size: 26upx;
				}
			}

			.list-price {
				margin-right: auto;

				&:before {
					content: '￥';
				}
			}
		}

		.product-image-wrapper {
			position: relative;
			border-radius: 3px;
			overflow: hidden;

			.product-image {
				width: 100%;
				height: 330upx;
				opacity: 1;
			}

			.image-tag {
				width: 80upx;
				height: 80upx;
			}
		}

	}

	.button-base {
		&.disabled {
			opacity: 0.5;
		}
	}
</style>