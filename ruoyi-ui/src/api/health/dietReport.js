import request from '@/utils/request'

export function listHealthDietReport(query) {
  return request({
    url: '/health/dietReport/list',
    method: 'get',
    params: query
  })
}

export function getHealthDietReport(reportId) {
  return request({
    url: '/health/dietReport/' + reportId,
    method: 'get'
  })
}

export function delHealthDietReport(reportIds) {
  return request({
    url: '/health/dietReport/' + reportIds,
    method: 'delete'
  })
}
