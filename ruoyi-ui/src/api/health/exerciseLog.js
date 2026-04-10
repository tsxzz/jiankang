import request from '@/utils/request'

export function listHealthExerciseLog(query) {
  return request({
    url: '/health/exerciseLog/list',
    method: 'get',
    params: query
  })
}

export function getHealthExerciseLog(logId) {
  return request({
    url: '/health/exerciseLog/' + logId,
    method: 'get'
  })
}

export function delHealthExerciseLog(logIds) {
  return request({
    url: '/health/exerciseLog/' + logIds,
    method: 'delete'
  })
}
