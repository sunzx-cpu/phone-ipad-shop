<template>
	<view class="content">
		<!-- 订单列表 -->
		<view class="order-item">
			<view class="i-top b-b">
				<text class="time">订单号: {{orderInfo.orderNo}}</text>
			</view>

			<scroll-view v-if="orderLength > 1" class="goods-box" scroll-x>
				<view @click="navProductDetail(goodsItem)" v-for="(goodsItem, goodsIndex) in orderInfo.orderInfos"
					:key="goodsIndex" class="goods-item">
					<image class="goods-img" :src="goodsItem.image" mode="aspectFill"></image>
				</view>
			</scroll-view>
			<view v-if="orderLength === 1" class="goods-box-single"
				v-for="(goodsItem, goodsIndex) in orderInfo.orderInfos" :key="goodsIndex">
				<image class="goods-img" :src="goodsItem.image" mode="aspectFill"></image>
				<view class="right">
					<text class="title clamp">{{goodsItem.goodsName}}</text>
					<text class="attr-box">x {{goodsItem.payNum}}</text>
					<text class="price">{{goodsItem.price}}</text>
				</view>
			</view>

			<view class="price-box">
				共
				<text class="num">{{orderInfo.orderInfos.length}}</text>
				件商品 实付款
				<text class="price">{{orderInfo.totalPrice}}</text>
			</view>
		</view>
		<view class="row b-b">
			<text class="tit">退款类型</text>
			<radio-group class="input" @change="radioChange">
				<label>
					<radio color="#ff4133" value="1" :checked="afterSaleType=='1'" /><text>仅退款</text>
				</label>
				<!-- 待发货状态只需要退款即可 -->
				<label v-if="orderInfo.status !== 1">
					<radio color="#ff4133" value="2" :checked="afterSaleType=='2'" /><text>退款退货</text>
				</label>
			</radio-group>
		</view>
		<view class="row">
			<text class="tit">退款金额</text>
			<input class="input" type="number" v-model="afterSaleAmount" placeholder="退款金额"
				placeholder-class="placeholder" />
		</view>
		<view class="aftersale-image">
			<text>上传凭证</text>
			<u-upload name="file" class="up-load" :fileList="imageUrlList" multiple :maxCount="6" :action="action"
				:header="header" ref="uploadRefs"></u-upload>
		</view>
		<view class="aftersale-desc">
			<text>问题描述</text>
			<textarea v-model="afterSaleDescription" :maxlength="500" rows="5" placeholder="请您在此描述问题(最多500字)"
				placeholder-class="placeholder"></textarea>
		</view>
		<view class="action-button safe-area-inset-bottom">
			<view class="button-base" @click="apply" v-if="!editModel">申请退款</view>
			<view class="button-base" @click="update" v-if="editModel">确认修改</view>
		</view>

	</view>
</template>

<script>
	import {
		applyRefund
	} from '@/api/shop'
	import {
		useUserStore
	} from '@/stores/user'

	const userStore = useUserStore()

	export default {
		data() {
			return {
				orderInfo: {},
				afterSaleType: '1', //退款类型(1-仅退款, 2-退款退货)
				afterSaleAmount: 0, //退款金额
				afterSaleDescription: '', //退款描述
				formData: {}, //上传图片form
				header: {
					token: userStore.temToken
				}, //上传图片header
				imageUrlList: [], //上传图片列表
				action: 'http://localhost:8084/api/upload/image' //上传图片后台地址
			}
		},
		onLoad(option) {
			console.log(JSON.parse(option.orderInfo))
			this.orderInfo = JSON.parse(option.orderInfo)
		},
		computed: {
			orderLength() {
				return this.orderInfo.orderInfos.length
			}
		},
		methods: {
			radioChange(e) {
				this.afterSaleType = e.detail.value;
			},
			//提交退款
			apply() {
				let imageList = this.$refs.uploadRefs.lists.filter(val => {
					return val.progress == 100;
				})
				this.imageUrlList = imageList.map(m => m.response.data.url).join(",")
				
				//校验退款金额
				if (this.afterSaleAmount <= 0 || this.afterSaleAmount > this.orderInfo.totalPrice) {
					this.$u.toast('退款金额有误');
					return;
				}
				//校验凭证
				if (this.imageUrlList.length === 0) {
					this.$u.toast('未上传凭证');
					return;
				}

				let options = {
					afterSaleType: this.afterSaleType,
					afterSaleAmount: this.afterSaleAmount,
					afterSaleDescription: this.afterSaleDescription,
					imageUrlList: this.imageUrlList,
					id: this.orderInfo.id
				}
				console.log(options)
				applyRefund(options).then(res => {
					this.$u.toast('退款申请已提交');
					setTimeout(() => {
						uni.navigateTo({
							url: '/pages/order/order?status=7'
						});
					}, 1000)
				});

			},
			navProductDetail(item) {
				uni.navigateTo({
					url: '/pages/product/product?id=' + item.productDTO.productUuid
				})
			},
		}
	}
</script>

<style lang="scss">
	page {
		background: $page-color-base;
		padding-top: 16upx;
	}

	.order-item {
		display: flex;
		flex-direction: column;
		padding-left: 30upx;
		background: #fff;
		margin-top: 16upx;

		.i-top {
			display: flex;
			align-items: center;
			height: 80upx;
			padding-right: 30upx;
			font-size: $font-base;
			color: $font-color-dark;
			position: relative;

			.time {
				flex: 1;
			}

			.state {
				color: $base-color;
			}
		}

		/* 多条商品 */
		.goods-box {
			height: 160upx;
			padding: 20upx 0;
			white-space: nowrap;

			.goods-item {
				width: 120upx;
				height: 120upx;
				display: inline-block;
				margin-right: 24upx;
			}

			.goods-img {
				display: block;
				width: 100%;
				height: 100%;
			}
		}

		/* 单条商品 */
		.goods-box-single {
			display: flex;
			padding: 20upx 0;

			.goods-img {
				display: block;
				width: 120upx;
				height: 120upx;
			}

			.right {
				flex: 1;
				display: flex;
				flex-direction: column;
				padding: 0 30upx 0 24upx;
				overflow: hidden;

				.title {
					font-size: $font-base + 2upx;
					color: $font-color-dark;
					line-height: 1;
				}

				.attr-box {
					font-size: $font-sm + 2upx;
					color: $font-color-light;
					padding: 10upx 12upx;
				}

				.price {
					font-size: $font-base + 2upx;
					color: $font-color-dark;

					&:before {
						content: '￥';
						font-size: $font-sm;
						margin: 0 2upx 0 8upx;
					}
				}
			}
		}

		.price-box {
			display: flex;
			justify-content: flex-end;
			align-items: baseline;
			padding: 20upx 30upx;
			font-size: $font-sm + 2upx;
			color: $font-color-light;

			.num {
				margin: 0 8upx;
				color: $font-color-dark;
			}

			.price {
				font-size: $font-lg;
				color: $font-color-dark;

				&:before {
					content: '￥';
					font-size: $font-sm;
					margin: 0 2upx 0 8upx;
				}
			}
		}
	}

	.aftersale-image {
		background-color: #fff;
		font-size: 30upx;
		color: $font-color-dark;
		margin: 20upx 0;
		padding: 30upx;
	}

	.aftersale-desc {
		background-color: #fff;
		font-size: 30upx;
		color: $font-color-dark;
		margin: 20upx 0;
		padding: 30upx;
	}

	.b-b {
		margin-top: 20upx;
	}

	.row {
		display: flex;
		align-items: center;
		position: relative;
		padding: 0 30upx;
		height: 110upx;
		background: #fff;

		.tit {
			flex-shrink: 0;
			width: 160upx;
			font-size: 30upx;
			color: $font-color-dark;
		}

		.input {
			flex: 1;
			font-size: 30upx;
			color: $font-color-dark;

			label {
				margin-left: 20upx;
			}

		}

		.icon-shouhuodizhi {
			font-size: 36upx;
			color: $font-color-light;
		}
	}

	.default-row {
		margin-top: 16upx;

		.tit {
			flex: 1;
		}

		switch {
			transform: translateX(16upx) scale(.9);
		}
	}

	.action-button {
		margin: 40upx;
		margin-bottom: 60px;
		background-color: #fff;
	}
</style>