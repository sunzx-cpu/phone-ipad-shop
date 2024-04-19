import request from '@/utils/request'

// 优惠券列表
export function couponLists(params?: Record<string, any>) {
    return request.get({ url: '/coupon/list', params })
}

// 优惠券详情
export function couponDetail(params: Record<string, any>) {
    return request.get({ url: '/coupon/detail', params })
}

// 优惠券新增
export function couponAdd(params: Record<string, any>) {
    return request.post({ url: '/coupon/add', params })
}

// 优惠券编辑
export function couponEdit(params: Record<string, any>) {
    return request.post({ url: '/coupon/edit', params })
}

// 优惠券删除
export function couponDelete(params: Record<string, any>) {
    return request.post({ url: '/coupon/del', params })
}
