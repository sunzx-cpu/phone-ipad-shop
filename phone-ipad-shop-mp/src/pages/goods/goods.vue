<template>
	<view>
		<view class="u-search-box">
			<u-search placeholder="请输入分类名称" v-model="state.goodsName" @custom="clearWaterFall"
				@search="clearWaterFall"></u-search>
		</view>
		<view class="goods-list">
			<z-paging ref="paging" :fixed="false" v-model="goodsList" @query="queryList" auto-show-back-to-top
				height="100%" safe-area-inset-bottom @refresherTouchend="clearWaterFall" :reload-when-refresh="false">
				<u-waterfall v-model="goodsList" ref="uWaterfall1">
					<template v-slot:left="{leftList}">
						<view class="demo-warter" v-for="(item, index) in leftList" :key="index">
							<navigator :url="`/pages/goods_detail/goods_detail?id=${item.id}`">
								<!-- 警告：微信小程序中需要hx2.8.11版本才支持在template中结合其他组件，比如下方的lazy-load组件 -->
								<u-lazy-load threshold="-450" border-radius="10" :image="item.image"
									:index="index"></u-lazy-load>
								<view class="demo-title">
									{{item.goodsName}}
								</view>
								<view class="demo-price">
									{{item.price}}元
								</view>
								<view class="demo-tag">
									<view class="demo-tag-owner">
										自营
									</view>
									<view class="demo-tag-text">
										放心购
									</view>
								</view>
								<view class="demo-shop">
									销量 {{item.sales}}
								</view>
							</navigator>
						</view>
					</template>
					<template v-slot:right="{rightList}">
						<view class="demo-warter" v-for="(item, index) in rightList" :key="index">
							<navigator :url="`/pages/goods_detail/goods_detail?id=${item.id}`">
								<u-lazy-load threshold="-450" border-radius="10" :image="item.image"
									:index="index"></u-lazy-load>
								<view class="demo-title">
									{{item.goodsName}}
								</view>
								<view class="demo-price">
									{{item.price}}元
								</view>
								<view class="demo-tag">
									<view class="demo-tag-owner">
										自营
									</view>
									<view class="demo-tag-text">
										放心购
									</view>
								</view>
								<view class="demo-shop">
									销量 {{item.sales}}
								</view>
							</navigator>
						</view>
					</template>
				</u-waterfall>
			</z-paging>
		</view>
	</view>
</template>

<script lang="ts" setup>
	import { getGoodsList } from '@/api/shop'
	import { reactive, ref, shallowRef } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'

	const state = reactive<{
		goodsName : string
		categoryId : string
	}>({
		goodsName: '',
		categoryId: ''
	})

	const paging = shallowRef<any>(null)
	const uWaterfall1 = ref<any>(null)
	const goodsList = ref([])

	const queryList = async (pageNo : number, pageSize : number) => {

		try {
			const { lists } = await getGoodsList({
				goodsName: state.goodsName,
				categoryId: state.categoryId,
				pageNo: pageNo,
				pageSize: pageSize
			})
			paging.value.complete(lists)
		} catch (error) {
			paging.value.complete(false)
		}
	}

	const clearWaterFall = async () => {
		uWaterfall1.value.clear()
		paging.value.reload()
	}
	
	onLoad((options : any) => {
		if (options.categoryId) {
			state.categoryId = options.categoryId
			paging.value.reload()
		}
	})
</script>

<style lang="scss" scoped>
	.u-search-box {
		padding: 18rpx 30rpx;
		background-color: #fff;
	}

	.goods-list {
		height: calc(100vh - env(safe-area-inset-bottom));
	}

	.demo-warter {
		border-radius: 8px;
		margin: 5px;
		background-color: #ffffff;
		padding: 8px;
		position: relative;
	}

	.u-close {
		position: absolute;
		top: 32rpx;
		right: 32rpx;
	}

	.demo-image {
		width: 100%;
		border-radius: 4px;
	}

	.demo-title {
		font-size: 30rpx;
		margin-top: 5px;
		color: $u-main-color;
	}

	.demo-tag {
		display: flex;
		margin-top: 5px;
	}

	.demo-tag-owner {
		background-color: #eb766e;
		color: #FFFFFF;
		display: flex;
		align-items: center;
		padding: 4rpx 14rpx;
		border-radius: 50rpx;
		font-size: 20rpx;
		line-height: 1;
	}

	.demo-tag-text {
		border: 1px solid #eb766e;
		color: #eb766e;
		margin-left: 10px;
		border-radius: 50rpx;
		line-height: 1;
		padding: 4rpx 14rpx;
		display: flex;
		align-items: center;
		border-radius: 50rpx;
		font-size: 20rpx;
	}

	.demo-price {
		font-size: 30rpx;
		color: #eb766e;
		margin-top: 5px;
	}

	.demo-shop {
		font-size: 22rpx;
		color: $u-tips-color;
		margin-top: 5px;
	}
</style>