<template>
	<view class="news">
		<!-- 搜索 -->
		<navigator class="news-search px-[24rpx] py-[14rpx] bg-white" url="/pages/search/search">
			<u-search placeholder="请输入关键词搜索" disabled :show-action="false"></u-search>
		</navigator>

		<!-- 内容 -->
		<tabs :current="current" @change="handleChange" height="80" bar-width="60" :barStyle="{ bottom: '0' }">
			<tab v-for="(item, i) in tabList" :key="i" :name="item.name">
				<view class="news-list pt-[20rpx]">
					<news-list :cid="item.id" :i="i" :index="current" :refrash="refrash"></news-list>
				</view>
			</tab>
		</tabs>

		<uni-fab ref="fab" :pattern="pattern" horizontal="right" vertical="bottom" @fabClick="addNews()" />

		<u-popup v-model="showAddNews" mode="bottom">
			<view class="m-[40rpx] safe-area-inset-bottom">
				<u-form borderBottom :label-width="150">
					<u-form-item label="文章栏目" borderBottom>
						<u-action-sheet :list="articleCateList" v-model="showArticleCate"
							@click="articleCateCallback"></u-action-sheet>
						<u-input class="flex-1" disabled v-model="formData.cName" :border="false" placeholder="请选择文章栏目"
							@click="showArticleCate = true" />
					</u-form-item>
					<u-form-item label="文章标题" borderBottom>
						<u-input class="flex-1" type="text" v-model="formData.title" placeholder="请输入文章标题"
							:border="false" />
					</u-form-item>
					<u-form-item label="文章简介" borderBottom>
						<u-input class="flex-1" type="text" v-model="formData.intro" placeholder="请输入文章简介"
							:border="false" />
					</u-form-item>
					<u-form-item label="封面图片" borderBottom>
						<u-upload name="file" class="up-load" :fileList="formData.image" :maxCount="1" :action='action'
							:header="header" ref="imageRef"></u-upload>
					</u-form-item>
					<u-form-item label="作者姓名" borderBottom>
						<u-input class="flex-1" type="text" v-model="formData.author" placeholder="请输入作者姓名"
							:border="false" />
					</u-form-item>
					<u-form-item label="文章描述" borderBottom>
						<u-input class="flex-1" type="text" v-model="formData.summary" placeholder="请输入文章描述"
							:border="false" />
					</u-form-item>
					<u-form-item label="文章内容" borderBottom>
						<u-input class="flex-1" type="textarea" v-model="formData.content" placeholder="请输入文章内容"
							:border="false" />
					</u-form-item>
				</u-form>
				<view class="mt-[60rpx]">
					<u-button type="primary" shape="circle" @click="sendNews"> 发布 </u-button>
				</view>
			</view>
		</u-popup>

		<tabbar />
	</view>
</template>

<script lang="ts" setup>
	import { ref, reactive, computed } from 'vue'
	import { onLoad, onShow, onReady } from '@dcloudio/uni-app'
	import NewsList from './component/news-list.vue'
	import { getArticleCate, addArticle } from '@/api/news'
	import { useUserStore } from '@/stores/user'

	const tabList = ref<any>([])
	const current = ref<number>(0)
	const userStore = useUserStore()
	const action = ref<any>("http://localhost:8084/api/upload/image")
	const header = ref<any>({
		token: userStore.temToken
	})
	const showAddNews = ref<boolean>(false)
	const pattern = ref<any>({
		color: '#7A7E83',
		backgroundColor: '#fff',
		selectedColor: '#007AFF',
		buttonColor: '#007AFF',
		iconColor: '#fff'

	})
	const formData = ref<any>({
		cid: '',
		cName: '',
		title: '',
		intro: '',
		image: '',
		author: '',
		content: '',
		summary: '',
		isShow: 1
	})
	const showArticleCate = ref<boolean>(false)
	const articleCateList = ref<any>([])
	const imageRef = ref<any>()
	const refrash = ref<boolean>(false)

	const addNews = () => {
		showAddNews.value = true
	}

	const articleCateCallback = (index) => {
		formData.value.cName = articleCateList.value[index].text;
		formData.value.cid = articleCateList.value[index].id;
	}
	
	const sendNews = async () => {
		if (!formData.value.cid) return uni.$u.toast('请输入文章栏目')
		if (!formData.value.title) return uni.$u.toast('请输入文章标题')
		if (!formData.value.intro) return uni.$u.toast('请输入文章简介')
		if (!formData.value.author) return uni.$u.toast('请输入作者姓名')
		if (!formData.value.content) return uni.$u.toast('请输入文章内容')
		if (!formData.value.summary) return uni.$u.toast('请输入文章描述')
		let image = imageRef.value.lists.filter(val => {
			return val.progress == 100;
		})
		if (image.length == 0) return uni.$u.toast('请输入封面图片')
		formData.value.image = image[0].response.data.url
		formData.value.content = "<p>" + formData.value.content + "</p>"
		await addArticle(formData.value)
		uni.$u.toast('发布成功')
		showAddNews.value = false
		refrash.value = true
	}

	const handleChange = (index : number) => {
		console.log(index)
		current.value = Number(index)
		refrash.value = false
	}

	const getData = async () => {
		const data = await getArticleCate()
		articleCateList.value = data
		articleCateList.value.forEach(item => {
			item.text = item.name
		})
		tabList.value = [{ name: '全部', id: 0 }].concat(data)
	}

	onLoad((options) => {
		getData()
	})
</script>

<style lang="scss">
	.news {
		&-search {
			margin-bottom: 2rpx;
		}

		&-list {
			height: calc(100vh - 272rpx - env(safe-area-inset-bottom));
		}
	}
</style>