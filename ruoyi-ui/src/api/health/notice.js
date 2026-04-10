import request from '@/utils/request'

// 小程序公告列表（管理端分页）
export function listHealthNotice(query) {
  return request({
    url: '/health/notice/list',
    method: 'get',
    params: query
  })
}

export function getHealthNotice(noticeId) {
  return request({
    url: '/health/notice/' + noticeId,
    method: 'get'
  })
}

export function addHealthNotice(data) {
  return request({
    url: '/health/notice',
    method: 'post',
    data: data
  })
}

export function updateHealthNotice(data) {
  return request({
    url: '/health/notice',
    method: 'put',
    data: data
  })
}

export function delHealthNotice(noticeIds) {
  return request({
    url: '/health/notice/' + noticeIds,
    method: 'delete'
  })
}
