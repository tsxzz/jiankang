import request from '@/utils/request'

export function listHealthData(query) {
  return request({
    url: '/health/data/list',
    method: 'get',
    params: query
  })
}

export function getHealthData(dataId) {
  return request({
    url: '/health/data/' + dataId,
    method: 'get'
  })
}

export function addHealthData(data) {
  return request({
    url: '/health/data',
    method: 'post',
    data: data
  })
}

export function updateHealthData(data) {
  return request({
    url: '/health/data',
    method: 'put',
    data: data
  })
}

export function delHealthData(dataIds) {
  return request({
    url: '/health/data/' + dataIds,
    method: 'delete'
  })
}
