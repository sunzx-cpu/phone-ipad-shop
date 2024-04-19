import request from '@/utils/request'

// 购物车列表
export function cartLists(params?: Record<string, any>) {
    return request.get({ url: '/cart/list', params })
}

// 购物车详情
export function cartDetail(params: Record<string, any>) {
    return request.get({ url: '/cart/detail', params })
}

// 购物车新增
export function cartAdd(params: Record<string, any>) {
    return request.post({ url: '/cart/add', params })
}

// 购物车编辑
export function cartEdit(params: Record<string, any>) {
    return request.post({ url: '/cart/edit', params })
}

// 购物车删除
export function cartDelete(params: Record<string, any>) {
    return request.post({ url: '/cart/del', params })
}
