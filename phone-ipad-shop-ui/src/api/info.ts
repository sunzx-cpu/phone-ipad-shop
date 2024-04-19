import request from '@/utils/request'

// 商品订单详情列表
export function infoLists(params?: Record<string, any>) {
    return request.get({ url: '/info/list', params })
}

// 商品订单详情详情
export function infoDetail(params: Record<string, any>) {
    return request.get({ url: '/info/detail', params })
}

// 商品订单详情新增
export function infoAdd(params: Record<string, any>) {
    return request.post({ url: '/info/add', params })
}

// 商品订单详情编辑
export function infoEdit(params: Record<string, any>) {
    return request.post({ url: '/info/edit', params })
}

// 商品订单详情删除
export function infoDelete(params: Record<string, any>) {
    return request.post({ url: '/info/del', params })
}
