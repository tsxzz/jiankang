import request from '@/utils/request'

export function listHealthDietLog(query) {
  return request({
    url: '/health/dietLog/list',
    method: 'get',
    params: query
  })
}

export function getHealthDietLog(logId) {
  return request({
    url: '/health/dietLog/' + logId,
    method: 'get'
  })
}

export function delHealthDietLog(logIds) {
  return request({
    url: '/health/dietLog/' + logIds,
    method: 'delete'
  })
}
