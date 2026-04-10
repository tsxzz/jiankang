import request from '@/utils/request'

export function listAssessmentMethod(query) {
  return request({
    url: '/health/assessmentMethod/list',
    method: 'get',
    params: query
  })
}

export function getAssessmentMethod(methodId) {
  return request({
    url: '/health/assessmentMethod/' + methodId,
    method: 'get'
  })
}

export function addAssessmentMethod(data) {
  return request({
    url: '/health/assessmentMethod',
    method: 'post',
    data: data
  })
}

export function updateAssessmentMethod(data) {
  return request({
    url: '/health/assessmentMethod',
    method: 'put',
    data: data
  })
}

export function delAssessmentMethod(methodIds) {
  return request({
    url: '/health/assessmentMethod/' + methodIds,
    method: 'delete'
  })
}
