import request from '@/utils/request'

// 用户列表
export function getUserList(params: any) {
    return request.get({ url: '/user/list', params })
}

// 用户详情
export function getUserDetail(params: any) {
    return request.get({ url: '/user/detail', params })
}

// 用户编辑
export function userEdit(params: any) {
    return request.post({ url: '/user/edit', params })
}

// 用户删除
export function userDelete(params: any) {
    return request.post({ url: '/user/delete', params })
}

// 余额调整
export function adjustWallet(params: any) {
    return request.post({ url: '/user/adjustWallet', params })
}
