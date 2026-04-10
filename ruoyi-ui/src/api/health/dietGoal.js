import request from '@/utils/request'

export function listHealthDietGoal(query) {
  return request({
    url: '/health/dietGoal/list',
    method: 'get',
    params: query
  })
}

export function getHealthDietGoal(goalId) {
  return request({
    url: '/health/dietGoal/' + goalId,
    method: 'get'
  })
}

export function updateHealthDietGoal(data) {
  return request({
    url: '/health/dietGoal',
    method: 'put',
    data: data
  })
}
