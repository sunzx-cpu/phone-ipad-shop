import request from '@/utils/request'

// 商品收藏列表
export function collectLists(params?: Record<string, any>) {
    return request.get({ url: '/collect/list', params })
}

// 商品收藏详情
export function collectDetail(params: Record<string, any>) {
    return request.get({ url: '/collect/detail', params })
}

// 商品收藏新增
export function collectAdd(params: Record<string, any>) {
    return request.post({ url: '/collect/add', params })
}

// 商品收藏编辑
export function collectEdit(params: Record<string, any>) {
    return request.post({ url: '/collect/edit', params })
}

// 商品收藏删除
export function collectDelete(params: Record<string, any>) {
    return request.post({ url: '/collect/del', params })
}
