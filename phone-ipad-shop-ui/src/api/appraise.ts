import request from '@/utils/request'

// 评价列表
export function appraiseLists(params?: Record<string, any>) {
    return request.get({ url: '/appraise/list', params })
}

// 评价详情
export function appraiseDetail(params: Record<string, any>) {
    return request.get({ url: '/appraise/detail', params })
}

// 评价新增
export function appraiseAdd(params: Record<string, any>) {
    return request.post({ url: '/appraise/add', params })
}

// 评价编辑
export function appraiseEdit(params: Record<string, any>) {
    return request.post({ url: '/appraise/edit', params })
}

// 评价删除
export function appraiseDelete(params: Record<string, any>) {
    return request.post({ url: '/appraise/del', params })
}
