<template>
	<view class="index">
		<view v-for="(item, index) in state.pages" :key="index">
			<template v-if="item.name == 'search'">
				<w-search :content="item.content" :styles="item.styles" />
			</template>
			<template v-if="item.name == 'banner'">
				<w-banner :content="item.content" :styles="item.styles" />
			</template>
			<template v-if="item.name == 'nav'">
				<w-nav :content="item.content" :styles="item.styles" />
			</template>
		</view>

		<!-- 商品秒杀区 -->
		<view class="promotion-wrapper" v-for="(secKillGoods, index) in secKillGoodsList"
			v-if="secKillGoodsList.length>0">
			<view class="promotion-item" @click="toSecKill(secKillGoods.groupName)">
				<view class="f-header">
					<view class="tit-box">
						<text class="tit">{{secKillGoods.groupName}}</text>
					</view>
					<view class="tit2">
						<uni-countdown class="countdown" :show-day="false" :day="secKillGoods.secKillCountDown.days"
							:hour="secKillGoods.secKillCountDown.hours" :minute="secKillGoods.secKillCountDown.minutes"
							:second="secKillGoods.secKillCountDown.seconds" color="#FFFFFF" background-color="#333333" />
					</view>
				</view>
				<view class="promotion-item-product-list-wrapper">
					<scroll-view class="promotion-item-product-list" scroll-x>
						<view class="scoll-wrapper">
							<view v-for="(item, index) in secKillGoods.groupData" :key="index"
								class="promotion-item-product">

								<image class="product-image" :src="item.image" mode="aspectFill"></image>
								<image class="image-tag" src="/static/images/seckill-price.png" mode="aspectFit">
								</image>
								<text class="title clamp">{{item.goodsName}}</text>
								<span class="price">￥{{item.cprice}}</span>
								<span class="list-price">￥{{item.price}}</span>
							</view>
						</view>
					</scroll-view>
				</view>
			</view>
		</view>

		<view class="article" v-if="state.article.length">
			<view class="flex items-center article-title mx-[20rpx] my-[30rpx] text-2xl font-medium">
				最新资讯
			</view>
			<news-card v-for="item in state.article" :key="item.id" :news-id="item.id" :item="item" />
		</view>

		<view class="goods" v-if="state.goods.length">
			<view class="flex items-center article-title mx-[20rpx] my-[30rpx] text-2xl font-medium">
				热门商品
			</view>
			<goods-waterfall :list="state.goods" />
		</view>
		<tabbar />
	</view>
</template>

<script setup lang="ts">
	import { getIndex, getSecKillsGoodsList } from '@/api/shop'
	import { reactive, ref } from 'vue'
	import { getCountDownTimes } from '@/utils/util'

	const secKillCountDown = ref({})
	const secKillGoodsList = ref([])	//秒杀商品

	const state = reactive<{
		pages : any[]
		article : any[]
		goods : any[]
	}>({
		pages: [],
		article: [],
		goods: []
	})

	//首页秒杀
	const getSecKillGoodsList = async () => {
		const data = await getSecKillsGoodsList()
		secKillGoodsList.value = groupBy(data, "name")
		//如果有多个同时进行的秒杀活动，使用第一个秒杀活动做为倒计时
		if (secKillGoodsList.value.length > 0) {
			secKillGoodsList.value.forEach(item => {
				let secKillGoods = item.groupData[0];
				var endTimeStr = secKillGoods.endTime;
				var endTime = new Date(Date.parse(endTimeStr));
				var startTimeStr = secKillGoods.startTime;
				var startTime = new Date(Date.parse(startTimeStr));
				var diff = getCountDownTimes(secKillGoods.endTime);
				// console.log(diff)
				item.secKillCountDown = {
					days: diff[0],
					hours: diff[1],
					minutes: diff[2],
					seconds: diff[3]
				}
			})
		}
		// console.log(secKillGoodsList.value)
	}

	function groupBy(arr, key) {
		let result = [];
		if (arr == null) {
			return null;
		}
		arr.forEach(item => {
			let find = result.filter(d => d.groupName == item[key]);
			console.log(find)
			if (find.length > 0) {
				find[0].groupData.push(item);
			} else {
				let list = [];
				list.push(item);
				result.push({ "groupName": item[key], "groupData": list });
			}
		});
		return result;
	}

	const getData = async () => {
		const data = await getIndex()
		state.pages = JSON.parse(data.pages)
		state.article = data.article
		state.goods = data.goods
	}

	//秒杀
	function toSecKill(activityName) {
		uni.navigateTo({
			url: '/pages/goods/sec_kill?activityName=' + activityName
		})
	}

	getData()
	getSecKillGoodsList()
</script>

<style lang="scss">
	.article-title {
		&::before {
			content: '';
			width: 8rpx;
			height: 34rpx;
			display: block;
			margin-right: 10rpx;
			background: #eb766e;
		}
	}

	// 促销活动区
	.promotion-wrapper {
		display: flex;
		flex-wrap: wrap;
		margin: 10upx 0 10upx 0;

		.promotion-item {
			width: 100%;

			.f-header {
				display: flex;
				align-items: center;
				height: 80upx;
				padding: 20upx;
				background: #fff;

				image {
					flex-shrink: 0;
					width: 80upx;
					height: 80upx;
					margin-right: 20upx;
				}

				.tit-box {
					flex: 1;
					display: flex;
					flex-direction: column;
				}

				.tit {
					font-size: $font-lg +2upx;
					font-weight: bold;
					color: $font-color-dark;
					line-height: 1.3;
				}

				.tit2 {
					font-size: $font-base;
					color: $font-color-light;
					line-height: 1.3;
				}

				.icon-you {
					font-size: $font-lg +2upx;
					color: $font-color-light;
				}
			}

			.promotion-item-product-list-wrapper {
				width: 100%;
				overflow: hidden;
				margin-bottom: 10upx;

				.promotion-item-product-list {
					.scoll-wrapper {
						display: flex;
						align-items: flex-start;

						.more {
							display: flex;
							align-items: center;
							justify-content: center;
							flex-direction: column;
							flex-shrink: 0;
							width: 160upx;
							height: 160upx;
							border-radius: 6upx;
							background: #f3f3f3;
							font-size: $font-base;
							color: $font-color-light;

							text:first-child {
								margin-bottom: 4upx;
							}
						}
					}

					white-space: nowrap;
					padding: 20upx;
					border-radius: 6upx;
					background: #fff;
					box-shadow: 1px 1px 5px rgba(0, 0, 0, .2);
					position: relative;
					z-index: 1;

					.promotion-item-product {
						position: relative;
						width: 160upx;
						margin-right: 20upx;
						font-size: $font-sm+2upx;
						color: $font-color-dark;
						line-height: 1.8;

						.product-image {
							width: 160upx;
							height: 160upx;
							border-radius: 6upx;
						}

						.price {
							background: $uni-color-primary;
							color: #ffffff;
							padding: 5upx;
						}
					}
				}
			}
		}
	}

	.clamp {
		overflow: hidden;
		text-overflow: ellipsis;
		white-space: nowrap;
		display: block;
	}
</style>