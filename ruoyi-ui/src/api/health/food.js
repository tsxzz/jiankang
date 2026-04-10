import request from '@/utils/request'

export function listHealthFood(query) {
  return request({
    url: '/health/food/list',
    method: 'get',
    params: query
  })
}

export function getHealthFood(foodId) {
  return request({
    url: '/health/food/' + foodId,
    method: 'get'
  })
}

export function addHealthFood(data) {
  return request({
    url: '/health/food',
    method: 'post',
    data: data
  })
}

export function updateHealthFood(data) {
  return request({
    url: '/health/food',
    method: 'put',
    data: data
  })
}

export function delHealthFood(foodIds) {
  return request({
    url: '/health/food/' + foodIds,
    method: 'delete'
  })
}
