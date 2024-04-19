<template>
	<u-sticky>
		<u-tabs-swiper :list="tabsSwiper" :is-scroll="false" active-color="#eb766e" @change="changeTabs"
			:current="current"></u-tabs-swiper>
	</u-sticky>
	<z-paging v-show="current === 0" ref="paging" v-model="collectData" @query="queryList" :fixed="false" height="100%" use-page-scroll>
		<u-swipe-action :show="item.show" :index="index" v-for="(item, index) in collectData" :key="item.id"
			@click="handleCollect" :options="options" btn-width="120">
			<news-card :item="item" :newsId="item.articleId"></news-card>
		</u-swipe-action>
	</z-paging>
	<z-paging v-show="current === 1" ref="pagingGoods" v-model="collectGoodsData" @query="queryGoodsList" :fixed="false" height="100%" use-page-scroll>
		<u-swipe-action :show="item.show" :index="index" v-for="(item, index) in collectGoodsData" :key="item.id"
			@click="handleGoodsCollect" :options="options" btn-width="120">
			<goods-card :item="item" :goodsId="item.goodsId"></goods-card>
		</u-swipe-action>
	</z-paging>
</template>

<script lang="ts" setup>
	import { ref, reactive, shallowRef } from 'vue'
	import { getCollect, cancelCollect } from '@/api/news'
	import * as shop from '@/api/shop'

	const paging = shallowRef()
	const pagingGoods = shallowRef()
	const tabsSwiper = reactive<any>([{
		name: '新闻资讯'
	}, {
		name: '商品'
	}])
	const current = ref<any>(0)
	const options = reactive([
		{
			text: '取消收藏',
			style: {
				color: '#FFFFFF',
				backgroundColor: '#FF2C3C'
			}
		}
	])
	const collectData : any = ref([])
	const collectGoodsData : any = ref([])

	const queryList = async (pageNo, pageSize) => {
		const { lists } = await getCollect({
			pageNo: pageNo,
			pageSize: pageSize
		})
		lists.forEach((item) => {
			item.show = false
		})
		collectData.value = lists
		paging.value.complete(lists)
	}

	const handleCollect = async (index : number) : Promise<void> => {
		try {
			const articleId : number = collectData.value[index].articleId
			await cancelCollect({ articleId })
			uni.$u.toast('已取消收藏')
			paging.value.reload()
		} catch (err) {
			//TODO handle the exception
			console.log('取消收藏报错=>', err)
		}
	}
	
	const queryGoodsList = async (pageNo, pageSize) => {
		const { lists } = await shop.getCollectList({
			pageNo: pageNo,
			pageSize: pageSize
		})
		lists.forEach((item) => {
			item.show = false
		})
		collectGoodsData.value = lists
		pagingGoods.value.complete(lists)
	}
	
	const handleGoodsCollect = async (index : number) : Promise<void> => {
		try {
			const goodsId : number = collectGoodsData.value[index].goodsId
			await shop.cancelCollect({ goodsId })
			uni.$u.toast('已取消收藏')
			pagingGoods.value.reload()
		} catch (err) {
			//TODO handle the exception
			console.log('取消收藏报错=>', err)
		}
	}
	
	// 切换tab
	function changeTabs(index) {
		if (index === 0) {
			paging.value.reload()
		}
		if (index === 1) {
			pagingGoods.value.reload()
		}
		current.value = index
	}
</script>

<style scoped></style>