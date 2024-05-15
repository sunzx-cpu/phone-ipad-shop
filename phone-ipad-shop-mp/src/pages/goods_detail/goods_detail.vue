<template>
	<view class="goods">
		<u-sticky>
			<u-tabs-swiper :list="tabsSwiper" :is-scroll="false" active-color="#eb766e" @change="changeTabs"
				:current="current"></u-tabs-swiper>
		</u-sticky>
		<u-swiper :list="swiper" height="800" class="first"></u-swiper>
		<view class="mx-[20rpx] my-[30rpx]">
			<u-row>
				<view class="pl-[15px]">
					<u-col span="12">
						<view class="goods-title">{{ goods.goodsName }}</view>
					</u-col>
					<u-col span="12">
						<view class="goods-desc">{{ goods.descript }}</view>
					</u-col>
					<u-col span="12">
						<view class="goods-price">￥{{ goods.price }}</view>
					</u-col>
				</view>
			</u-row>
			<view class="goods-express">
				<u-col span="6">
					<view>销量：{{ goods.sales }}</view>
				</u-col>
				<u-col span="6">
					<view>剩余：{{ goods.stock }}</view>
				</u-col>
			</view>
		</view>

		<u-cell-group class="goods-cell-group second">
			<u-cell-item border-top title="详情" :arrow="false" hover-class="none"></u-cell-item>
		</u-cell-group>
		<u-cell-group class="goods-cell-group">
			<view class="goods-detail">
				<u-parse :html="goods.detail"></u-parse>
			</view>
		</u-cell-group>

		<u-cell-group class="goods-cell-group three">
			<u-cell-item border-top title="评论" :arrow="false" hover-class="none"></u-cell-item>
		</u-cell-group>
		<u-cell-group class="goods-cell-group" v-if="evaluateList.length > 0">
			<view class="list-box">
				<view class="list-tab">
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
								<view class="item-right-v3">
									<u-rate :count="5" readonly v-model="item.goodsScore" :allowHalf="true"
										activeColor="#FE8938" :gutter="0"></u-rate>
									<text class="rate-text1">{{item.goodsScore}}分</text>
								</view>
								<view class="item-right-v2">
									<text class="info-text">{{item.comment}}</text>
								</view>
							</view>
						</view>
						<view class="li-img-ls" v-if="item.pics">
							<view class="li-imgs" v-if="item.pics" v-for="(imgItem,imgIndex) in item.pics" :key="imgIndex">
								<u-image class="li-imgs-img" :border-radius="5" :src="imgItem" width="80px"
									height="80px" :lazy-load="true"></u-image>
							</view>

						</view>
					</view>
				</view>
			</view>
		</u-cell-group>
		
		<view style="height: 40px;"></view>

		<view class="navigation">
			<view class="left">
				<navigator url="/pages/index/index">
					<view class="item">
						<u-icon name="home" :size="40" :color="$u.color['contentColor']"></u-icon>
						<view class="text u-line-1">主页</view>
					</view>
				</navigator>
				<view class="item" @click="handleAddCollect(goods.id)">
					<u-icon :name="goods.collect ? 'heart-fill' : 'heart'" size="40"
						:color="goods.collect ? '#eb766e' : '#606266'"></u-icon>
					<view class="text u-line-1">收藏</view>
				</view>
				<navigator url="/pages/cart/cart">
					<view class="item car">
						<u-icon name="shopping-cart" :size="40" :color="$u.color['contentColor']"></u-icon>
						<view class="text u-line-1">购物车</view>
					</view>
				</navigator>
			</view>
			<view class="right">
				<view class="cart btn u-line-1" @click="addCart(0)">加入购物车</view>
				<view class="buy btn u-line-1" @click="addCart(1)">立即购买</view>
			</view>
		</view>

		<u-popup v-model="showSku" mode="bottom" border-radius="14" safe-area-inset-bottom closeable>
			<view>
				<view class="sku">
					<view class="sku-left">
						<image :src="goods.image" mode="aspectFill"></image>
					</view>
					<view class="sku-right">
						<view class="price">￥{{ goods.price }}</view>
						<view class="stock">剩余 {{ goods.stock }} 件</view>
						<view class="flex flex-col justify-center center u-padding-top-10" v-if="goods.specType === '1'">
							<view>规格:{{goods.specName}}</view>
							<view class="flex u-direction-row justify-between u-padding-top-10">
								<view class="u-padding-left-10" v-for="(item,index) in goods.attrs" :key="index" @click="clickSku(item, index)">
									<u-tag :text="item.attrValue" type="error"
										:mode="index === skuIndex ? 'dark' : 'plain'" shape="circle" />
								</view>
							</view>
						</view>
						<view class="num">
							<u-number-box v-model="goodsNum"></u-number-box>
						</view>
					</view>
				</view>
				<view class="ml-[20rpx] mr-[20rpx]">
					<u-button :custom-style="customStyle" hover-class="none" shape="circle"
						@click="submitCart()">确定</u-button>
				</view>
			</view>
		</u-popup>
	</view>
</template>

<script lang="ts" setup>
	import { ref, reactive } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'
	import { getGoodsDetail, addShopCart, addCollect, cancelCollect, getEvaluateList } from '@/api/shop'

	const goods = ref<any>({})
	const evaluateList = ref<any>({})
	const tabsSwiper = reactive<any>([{
		name: '商品'
	}, {
		name: '详情'
	}, {
		name: '评价'
	}])
	const current = ref<any>(0)
	const swiper = ref<any>([])
	const showSku = ref<boolean>(false)
	const goodsNum = ref<number>(1)
	const payType = ref<number>(0)
	const skuIndex = ref<number>(-1)

	const customStyle = reactive<any>({
		backgroundColor: '#eb766e',
		color: '#FFF'
	})

	let goodsId = 0

	const clickSku = async (item, index) => {
		skuIndex.value = index
		goods.value.price = item.price
		goods.value.attrId = item.id
	}

	// 商品详情
	const getData = async (id : number) => {
		goods.value = await getGoodsDetail({ id })
		swiper.value.push(goods.value.image)
	}

	// 评价列表
	const queryEvaluateList = async (goodsId : number) => {
		evaluateList.value = await getEvaluateList({ goodsId })
	}

	// 切换tab
	function changeTabs(index) {
		let className = ""
		if (index === 0) {
			className = '.first'
		}
		if (index === 1) {
			className = '.second'
		}
		if (index === 2) {
			className = '.three'
		}
		uni.createSelectorQuery().select(className).boundingClientRect(data => {//目标位置的节点：类class或者id
			uni.createSelectorQuery().select(".goods").boundingClientRect(res => {//最外层盒子的节点：类class或者id
				uni.pageScrollTo({
					duration: 100,//过渡时间
					scrollTop: data.top - res.top,//如果置顶
				})
			}).exec()
		}).exec();
		current.value = index
	}

	// 点击购买按钮
	const addCart = async (type : number) => {
		showSku.value = true
		// 添加购物车
		if (type === 0) {
			payType.value = 0
		}
		// 立即购买
		if (type === 1) {
			payType.value = 1
		}
	}

	// 购买
	function submitCart() {
		if (goodsNum.value === 0) {
			uni.$u.toast('购买数量不能为0')
			return
		}
		showSku.value = true
		addShopCart({
			goodsId: goods.value.id,
			cartNum: goodsNum.value,
			attrId: goods.value.attrId
		}).then(() => {
			showSku.value = false
			uni.$u.toast('添加购物车成功')
		})
		// 添加购物车
		if (payType.value === 0) { }
		// 立即购买
		if (payType.value === 1) {
			uni.navigateTo({
				url: '/pages/cart/cart'
			})
		}
	}

	// 收藏
	const handleAddCollect = async (goodsId : number) => {
		try {
			if (goods.value.collect) {
				await cancelCollect({ goodsId })
				uni.$u.toast('已取消收藏')
			} else {
				await addCollect({ goodsId })
				uni.$u.toast('收藏成功')
			}
			getData(goodsId)
		} catch (e) {
			//TODO handle the exception
		}
	}

	onLoad((options : any) => {
		goodsId = parseInt(options.id)
		swiper.value = []
		getData(goodsId)
		queryEvaluateList(goodsId)
	})
</script>

<style lang="scss" scoped>
	.goods {
		padding-bottom: 50px;
		background-color: #FFF;

		&-desc {
			font-size: 12px;
			color: #999999;
			letter-spacing: 0;
			line-height: 18px;
			margin: 6px 0;
		}

		&-detail {
			padding: 15px;
			font-size: 14px;
		}

		&-title {
			font-size: 16px;
		}

		&-price {
			color: #eb766e;
		}

		&-express {
			color: #999;
			font-size: 12px;
			padding: 5px 15px;
		}

		&-cell-group {
			margin: 15px 0;

			.van-cell__value {
				color: #999;
			}
		}

		&-tag {
			margin-left: 5px;
		}
	}

	.navigation {
		width: 100%;
		display: flex;
		border: solid 2rpx #f2f2f2;
		background-color: #ffffff;
		padding: 16rpx 0;
		position: fixed;
		bottom: 0;
		padding-bottom: 0;
		padding-bottom: constant(safe-area-inset-bottom);
		padding-bottom: env(safe-area-inset-bottom);

		.left {
			display: flex;
			font-size: 20rpx;

			.item {
				margin: 0 30rpx;

				&.car {
					text-align: center;
					position: relative;

					.car-num {
						position: absolute;
						top: -10rpx;
						right: -10rpx;
					}
				}
			}
		}

		.right {
			display: flex;
			font-size: 28rpx;
			align-items: center;

			.btn {
				line-height: 66rpx;
				padding: 0 30rpx;
				border-radius: 36rpx;
				color: #ffffff;
			}

			.cart {
				background-color: #eb766e;
				margin-right: 30rpx;
			}

			.buy {
				background-color: #f44;
			}
		}
	}

	.sku {
		display: flex;
		margin: 20rpx;

		&-left {
			margin-right: 20rpx;

			image {
				width: 200rpx;
				height: 200rpx;
				border-radius: 10rpx;
			}
		}

		&-right {
			align-items: center;

			.price {
				font-size: 28rpx;
				line-height: 50rpx;
				color: #eb766e;
			}

			.stock {
				color: #999;
				font-size: 12px;
			}

			.num {
				margin: 20% 0 0 90%;
			}
		}
	}

	// 列表 start
	.list-tab {
		width: 100%;
		display: flex;
		flex-direction: column;
	}

	.item-ul {
		background-color: #ffffff;
		border-bottom: 1px solid #dfdfdf;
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