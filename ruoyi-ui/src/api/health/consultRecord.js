import request from '@/utils/request'

export function listConsultRecord(query) {
  return request({
    url: '/health/consultRecord/list',
    method: 'get',
    params: query
  })
}

export function getConsultRecord(recordId) {
  return request({
    url: '/health/consultRecord/' + recordId,
    method: 'get'
  })
}

export function replyConsultRecord(data) {
  return request({
    url: '/health/consultRecord/reply',
    method: 'put',
    data: data
  })
}

export function delConsultRecord(recordIds) {
  return request({
    url: '/health/consultRecord/' + recordIds,
    method: 'delete'
  })
}
