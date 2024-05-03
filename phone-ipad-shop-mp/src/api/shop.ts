import request from '@/utils/request'

//首页数据
export function getIndex() {
	return request.get({ url: '/index/index' })
}

// 装修页面
export function getDecorate(data : any) {
	return request.get({ url: '/index/decorate', data })
}

/**
 * @description 热门搜索
 */
export function getHotSearch() {
	return request.get({ url: '/index/hotSearch' })
}
// -----------------------------商品接口--------------------------------
/**
 * @description 获取商品分类
 */
export function getGoodsCate(data : any) {
	return request.get({ url: '/shop/category', data })
}

/**
 * @description 查询商品列表
 */
export function getGoodsList(data : any) {
	return request.get({ url: '/shop/goodsList', data })
}

/**
 * @description 获取商品详情
 */
export function getGoodsDetail(data : { id : number }) {
	return request.get({ url: '/shop/goodsDetail', data: data }, { isAuth: true })
}

/**
 * @description 加入购物车
 */
export function addShopCart(data : any) {
	return request.post({ url: '/shop/addCart', data: data }, { isAuth: true })
}

/**
 * @description 查询购物车
 */
export function getCartList() {
	return request.get({ url: '/shop/cartList'}, { isAuth: true })
}

/**
 * @description 修改购物车选中状态
 */
export function updateCartChecked(data : any) {
	return request.post({ url: '/shop/updateCartChecked', data: data}, { isAuth: true })
}

/**
 * @description 预下单
 */
export function previewOrder(data : any) {
	return request.post({ url: '/shop/previewOrder', data: data}, { isAuth: true })
}

/**
 * @description 创建订单
 */
export function createOrder(data : any) {
	return request.post({ url: '/shop/createOrder', data: data}, { isAuth: true })
}

/**
 * @description 添加用户地址
 */
export function addUserAddress(data : any) {
	return request.post({ url: '/shop/addUserAddress', data: data}, { isAuth: true })
}

/**
 * @description 查询用户地址列表
 */
export function getUserAddressList() {
	return request.get({ url: '/shop/userAddressList'}, { isAuth: true })
}

/**
 * @description 查询用户地址信息
 */
export function getUserAddress(data : { id : number }) {
	return request.get({ url: '/shop/userAddress', data: data }, { isAuth: true })
}

/**
 * @description 删除用户地址信息
 */
export function deleteUserAddress(data : { id : number }) {
	return request.get({ url: '/shop/deleteUserAddress', data: data }, { isAuth: true })
}

/**
 * @description 订单支付
 */
export function payOrder(data : any) {
	return request.post({ url: '/shop/payOrder', data: data}, { isAuth: true })
}

/**
 * @description 订单列表
 */
export function getOrderList(data : any) {
	return request.get({ url: '/shop/orderList', data}, { isAuth: true })
}

/**
 * @description 收藏列表
 */
export function getCollectList(data : any) {
	return request.get({ url: '/shop/collectList', data}, { isAuth: true })
}

/**
 * @description 收藏加入
 */
export function addCollect(data : any) {
	return request.post({ url: '/shop/addCollect', data: data}, { isAuth: true })
}

/**
 * @description 收藏取消
 */
export function cancelCollect(data : any) {
	return request.post({ url: '/shop/cancelCollect', data: data}, { isAuth: true })
}

/**
 * @description 取消订单
 */
export function cancelOrder(data : any) {
	return request.post({ url: '/shop/cancelOrder', data: data}, { isAuth: true })
}

/**
 * @description 确认收货
 */
export function receiveOrder(data : any) {
	return request.post({ url: '/shop/receiveOrder', data: data}, { isAuth: true })
}

/**
 * @description 订单评价
 */
export function orderEvaluation(data : any) {
	return request.post({ url: '/shop/orderEvaluation', data: data}, { isAuth: true })
}

/**
 * @description 评价列表
 */
export function getEvaluateList(data : { goodsId : number }) {
	return request.get({ url: '/shop/evaluateList', data: data}, { isAuth: true })
}

/**
 * @description 添加留言
 */
export function addMessage(data : any) {
	return request.post({ url: '/shop/addMessage', data: data}, { isAuth: true })
}

/**
 * @description 留言列表
 */
export function getMessageList() {
	return request.get({ url: '/shop/messageList'}, { isAuth: true })
}

/**
 * @description 优惠券列表
 */
export function getCouponList(data : any) {
	return request.get({ url: '/shop/couponList', data: data})
}

/**
 * @description 领取优惠券
 */
export function claimCoupons(data : any) {
	return request.post({ url: '/shop/claimCoupons', data: data}, { isAuth: true })
}

/**
 * @description 我的优惠券列表
 */
export function myCouponList() {
	return request.get({ url: '/shop/myCouponList'}, { isAuth: true })
}

/**
 * @description 申请退款
 */
export function applyRefund(data : any) {
	return request.post({ url: '/shop/applyRefund', data: data}, { isAuth: true })
}

/**
 * @description 查询秒杀商品列表
 */
export function getSecKillsGoodsList(data : any) {
	return request.get({ url: '/shop/secKillGoodsList', data: data})
}

/**
 * @description 删除订单
 */
export function deleteOrder(data : any) {
	return request.post({ url: '/shop/deleteOrder', data: data}, { isAuth: true })
}

/**
 * @description 删除订单
 */
export function deleteCart(data : any) {
	return request.get({ url: '/shop/deleteCart', data: data}, { isAuth: true })
}