import request from '@/utils/request'

// 商品活动列表
export function activityLists(params?: Record<string, any>) {
    return request.get({ url: '/activity/list', params })
}

// 商品活动详情
export function activityDetail(params: Record<string, any>) {
    return request.get({ url: '/activity/detail', params })
}

// 商品活动新增
export function activityAdd(params: Record<string, any>) {
    return request.post({ url: '/activity/add', params })
}

// 商品活动编辑
export function activityEdit(params: Record<string, any>) {
    return request.post({ url: '/activity/edit', params })
}

// 商品活动删除
export function activityDelete(params: Record<string, any>) {
    return request.post({ url: '/activity/del', params })
}
