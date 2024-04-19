<template>
	<view>
		<view class="u-margin-15 bg-white">
			<u-input v-model="content" type="textarea" border placeholder="请输入您要留言的内容" height="200" />
		</view>
		<view class="text-center">
			<u-button size="medium" @click="submit">提交</u-button>
		</view>
		<view class="item-ul" v-for="(item, index) in evaluateList" :key="index">
			<view class="item-li">
				<view class="item-left">
					<u-avatar :src="item.avatar" size="mini"></u-avatar>
				</view>
				<view class="item-right">
					<view class="item-right-v1">
						<text class="h3">{{item.nickName}}</text>
						<text class="p-time">{{item.createTime}}</text>
					</view>
					<view class="item-right-v2">
						<text class="info-text">{{item.content}}</text>
					</view>
				</view>
			</view>
		</view>
		<tabbar />
	</view>
</template>

<script lang="ts" setup>
	import { ref, reactive } from 'vue'
	import { addMessage, getMessageList } from '@/api/shop'
	
	const content = ref<any>()
	const evaluateList = ref<any>({})
	
	// 评论列表
	const queryMessageList = async () => {
		evaluateList.value = await getMessageList()
	}
	
	const submit = async () => {
		console.log(content.value)
		if (!content.value) {
			uni.$u.toast('请填写留言内容')
			return
		}
		await addMessage({content: content.value}).then((res) => {
			uni.$u.toast('留言成功')
			content.value = ""
			queryMessageList()
		}).catch(() => {
			uni.$u.toast('留言失败')
		})
	}
	
	queryMessageList()
</script>

<style lang="scss" scoped>
	// 列表 start
	.list-tab {
		width: 100%;
		display: flex;
		flex-direction: column;
	}

	.item-ul {
		background-color: #ffffff;
		border: 1px solid #dfdfdf;
		border-radius: 10px;
		margin: 20rpx;
	}

	.item-ul .item-li {
		display: flex;
		justify-content: center;
		align-items: center;
		padding: 30rpx;
	}

	.item-right {
		flex: 1;
		margin-left: 30upx;
	}

	.item-right-v1 {
		display: flex;
		justify-content: space-between;
		width: 100%;
	}

	.p-time {
		font-size: 26rpx;
	}

	.item-right-v1 .h3 {
		font-weight: bold;
		font-size: 30rpx;
	}

	.item-right-v2 {
		display: flex;
		justify-content: space-between;
		color: #a3a3a3;
		font-size: 26upx;
		margin-top: 20rpx;
	}

	.info-text {
		display: -webkit-box;
		// -webkit-box-orient: vertical;
		// -webkit-line-clamp: 1;
		// overflow: hidden;
	}

	.item-right-v3 {
		display: flex;
		align-items: center;
		margin-top: 20rpx;
	}

	.rate-text1 {
		margin-left: 10rpx;
		font-size: 26rpx;
	}

	// 列表 end
	.list-box {
		flex: 1;
		width: 100%;
		overflow: auto;
	}

	.li-img-ls {
		width: 90%;
		margin: 0 auto;
		display: flex;
		align-items: center;
		flex-wrap: wrap;
		margin-bottom: 10upx;
	}

	.li-imgs {
		flex: 0 1 25%;
		padding: 0 0 10upx;


		.li-imgs-img {
			display: flex;
		}
	}
</style>