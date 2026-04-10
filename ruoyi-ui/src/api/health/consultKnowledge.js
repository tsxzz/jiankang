import request from '@/utils/request'

export function listConsultKnowledge(query) {
  return request({
    url: '/health/consultKnowledge/list',
    method: 'get',
    params: query
  })
}

export function getConsultKnowledge(kbId) {
  return request({
    url: '/health/consultKnowledge/' + kbId,
    method: 'get'
  })
}

export function addConsultKnowledge(data) {
  return request({
    url: '/health/consultKnowledge',
    method: 'post',
    data: data
  })
}

export function updateConsultKnowledge(data) {
  return request({
    url: '/health/consultKnowledge',
    method: 'put',
    data: data
  })
}

export function delConsultKnowledge(kbIds) {
  return request({
    url: '/health/consultKnowledge/' + kbIds,
    method: 'delete'
  })
}
