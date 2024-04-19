import request from '@/utils/request'

// 通知设置列表
export function noticeLists(params: any) {
    return request.get({ url: '/setting/notice/list', params })
}

// 通知设置详情
export function noticeDetail(params: any) {
    return request.get({ url: '/setting/notice/detail', params })
}

// 通知设置保存
export function setNoticeConfig(params: any) {
    return request.post({ url: '/setting/notice/save', params })
}

// 短信设置列表
export function smsLists() {
    return request.get({ url: '/setting/sms/list' })
}

// 短信设置详情
export function smsDetail(params: any) {
    return request.get({ url: '/setting/sms/detail', params })
}

// 短信设置保存
export function setSmsConfig(params: any) {
    return request.post({ url: '/setting/sms/save', params })
}

// 留言列表
export function messageLists(params?: Record<string, any>) {
    return request.get({ url: '/message/list', params })
}

// 留言详情
export function messageDetail(params: Record<string, any>) {
    return request.get({ url: '/message/detail', params })
}

// 留言新增
export function messageAdd(params: Record<string, any>) {
    return request.post({ url: '/message/add', params })
}

// 留言编辑
export function messageEdit(params: Record<string, any>) {
    return request.post({ url: '/message/edit', params })
}

// 留言删除
export function messageDelete(params: Record<string, any>) {
    return request.post({ url: '/message/del', params })
}
