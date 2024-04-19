import request from '@/utils/request'

// 城市列表
export function cityLists(params?: Record<string, any>) {
    return request.get({ url: '/city/list', params })
}

// 城市详情
export function cityDetail(params: Record<string, any>) {
    return request.get({ url: '/city/detail', params })
}

// 城市新增
export function cityAdd(params: Record<string, any>) {
    return request.post({ url: '/city/add', params })
}

// 城市编辑
export function cityEdit(params: Record<string, any>) {
    return request.post({ url: '/city/edit', params })
}

// 城市删除
export function cityDelete(params: Record<string, any>) {
    return request.post({ url: '/city/del', params })
}
