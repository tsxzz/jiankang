import request from '@/utils/request'

export function listHealthRecommendation(query) {
  return request({
    url: '/health/recommendation/list',
    method: 'get',
    params: query
  })
}

export function getHealthRecommendation(recId) {
  return request({
    url: '/health/recommendation/' + recId,
    method: 'get'
  })
}

export function addHealthRecommendation(data) {
  return request({
    url: '/health/recommendation',
    method: 'post',
    data: data
  })
}

export function updateHealthRecommendation(data) {
  return request({
    url: '/health/recommendation',
    method: 'put',
    data: data
  })
}

export function delHealthRecommendation(recIds) {
  return request({
    url: '/health/recommendation/' + recIds,
    method: 'delete'
  })
}
