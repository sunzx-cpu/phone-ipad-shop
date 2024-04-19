<template>
	<view class="page_pingjia2">
		<view v-for="(item, index) in orderInfos" :key="index">
			<view class="zhuti">
				<view class="touxiang">
					<u-image :showLoading="true" :src="item.image" width="80px" height="80px"></u-image>
				</view>
				<view class="heti">
					<view class="heti-title">{{item.goodsName}}</view>
					<view class="heti-title ht-price">￥{{item.price}}</view>
					<view class="text-rate">
						<view class="miaoshu" style="font-size: 12px;">服务评价</view>
						<view class="ve-rate">
							<u-rate :count="5" v-model="item.goodsScore" :allowHalf="true" activeColor="#FE8938"
								:gutter="0"></u-rate>
						</view>
					</view>
				</view>
			</view>
			<view class="dianping">
				<view class="kuang">
					<u-input type="textarea" border placeholder="请输入您的评价" v-model="item.comment" height="100"
						:maxlength="50"></u-input>
					<u-upload name="file" class="up-load" :fileList="item.pics" multiple :maxCount="6" :action='action'
						:header="header" :ref="(el) => setRef(el, item.id)"></u-upload>
				</view>
			</view>
		</view>
		<view class="mt-[60rpx] mx-[26rpx]">
			<u-button type="primary" shape="circle" hover-class="none" :custom-style="customStyle" @click="submit">
				提交
			</u-button>
		</view>
	</view>
</template>

<script lang="ts" setup>
	import { reactive, ref, toRefs } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { orderEvaluation } from '@/api/shop'
	import { useUserStore } from '@/stores/user'

	const orderInfo = ref<any>({})
	const uploadRefs = ref<any>([]);
	const setRef = (el, id) => {
		if (el) {
			uploadRefs.value[id] = el;
		}
	}
	const orderInfos = ref<any>([])
	const userStore = useUserStore()
	const action = ref<any>("http://localhost:8084/api/upload/image")
	const header = ref<any>({
		token: userStore.temToken
	})
	const customStyle = reactive<any>({
		backgroundColor: '#eb766e',
		color: '#FFF'
	})

	onLoad((options : any) => {
		const data = JSON.parse(options.orderInfo)
		orderInfo.value = data
		orderInfo.value.orderInfos.forEach(item => {
			item.goodsScore = 0
			item.comment = ""
			orderInfos.value.push(item)
		})
	})

	function submit() {
		orderInfos.value.forEach((item) => {
			let imageList = uploadRefs.value[item.id].lists.filter(val => {
				return val.progress == 100;
			})
			item.pics = imageList.map(m => m.response.data.url).join(",")
		})
		// console.log(orderInfos.value)
		orderEvaluation(JSON.stringify(orderInfos.value)).then((res) => {
			uni.redirectTo({
				url: '/pages/order/order'
			});
			uni.$u.toast('评价成功')
		}).catch(() => {
			uni.$u.toast('评价失败')
		})
	}
</script>

<style scoped lang="scss">
	.page_pingjia2 {
		height: 100vh;
		width: 100vw;
		background-color: #F4F4F6;

		.pingjia2 {
			color: #fff;

		}

		.zhuti {
			display: flex;
			align-items: center;
			// height: 200upx;
			width: 100%;
			background-color: #ffffff;
		}

		.ve-rate {
			margin-left: 5px;
		}

		.kuang {
			padding-top: 30upx;
			width: 95%;
			padding-left: 10px;
		}

		.up-load {
			margin-top: 30upx;
		}


		.dianping {
			margin-bottom: 20upx;
			height: 100%;
			width: 100%;
			background-color: #ffffff;
			position: relative;
		}

		.miaoshu {
			margin-top: 3px;
			display: flex;
			color: #888888;
		}

		.heti {
			width: 100%;
			margin-left: 15px;

			.heti-title {
				width: 95%;
				font-size: 14px;
				font-weight: 600;
			}

			.ht-price {
				margin-top: 20upx;
			}

			.text-rate {
				display: flex;
				align-items: center;
				margin-top: 20upx;
			}

		}

		.touxiang {
			margin-left: 10px;
		}
	}
</style>