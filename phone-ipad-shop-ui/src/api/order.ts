import request from '@/utils/request'

// 商品订单列表
export function orderLists(params?: Record<string, any>) {
    return request.get({ url: '/order/list', params })
}

// 商品订单详情
export function orderDetail(params: Record<string, any>) {
    return request.get({ url: '/order/detail', params })
}

// 商品订单新增
export function orderAdd(params: Record<string, any>) {
    return request.post({ url: '/order/add', params })
}

// 商品订单编辑
export function orderEdit(params: Record<string, any>) {
    return request.post({ url: '/order/edit', params })
}

// 商品订单删除
export function orderDelete(params: Record<string, any>) {
    return request.post({ url: '/order/del', params })
}

// 商品发货
export function orderDelivery(params: Record<string, any>) {
    return request.post({ url: '/order/deliveryOrder', params })
}

// 商品发货
export function refundOrder(params: Record<string, any>) {
    return request.post({ url: '/order/refundOrder', params })
}
