import request from '@/utils/request'

// 商品规格列表
export function specLists(params?: Record<string, any>) {
    return request.get({ url: '/spec/list', params })
}

// 商品规格详情
export function specDetail(params: Record<string, any>) {
    return request.get({ url: '/spec/detail', params })
}

// 商品规格新增
export function specAdd(params: Record<string, any>) {
    return request.post({ url: '/spec/add', params })
}

// 商品规格编辑
export function specEdit(params: Record<string, any>) {
    return request.post({ url: '/spec/edit', params })
}

// 商品规格删除
export function specDelete(params: Record<string, any>) {
    return request.post({ url: '/spec/del', params })
}
