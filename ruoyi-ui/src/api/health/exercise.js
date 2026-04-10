import request from '@/utils/request'

export function listHealthExercise(query) {
  return request({
    url: '/health/exercise/list',
    method: 'get',
    params: query
  })
}

export function getHealthExercise(exerciseId) {
  return request({
    url: '/health/exercise/' + exerciseId,
    method: 'get'
  })
}

export function addHealthExercise(data) {
  return request({
    url: '/health/exercise',
    method: 'post',
    data: data
  })
}

export function updateHealthExercise(data) {
  return request({
    url: '/health/exercise',
    method: 'put',
    data: data
  })
}

export function delHealthExercise(exerciseIds) {
  return request({
    url: '/health/exercise/' + exerciseIds,
    method: 'delete'
  })
}
