import request from '@/utils/request'

// 商品列表
export function goodsLists(params?: Record<string, any>) {
    return request.get({ url: '/goods/list', params })
}

// 商品详情
export function goodsDetail(params: Record<string, any>) {
    return request.get({ url: '/goods/detail', params })
}

// 商品新增
export function goodsAdd(params: Record<string, any>) {
    return request.post({ url: '/goods/add', params })
}

// 商品编辑
export function goodsEdit(params: Record<string, any>) {
    return request.post({ url: '/goods/edit', params })
}

// 商品删除
export function goodsDelete(params: Record<string, any>) {
    return request.post({ url: '/goods/del', params })
}

// 规格列表
export function specSelectList(params?: Record<string, any>) {
    return request.get({ url: '/spec/selectList', params })
}
