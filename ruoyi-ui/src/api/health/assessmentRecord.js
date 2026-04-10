import request from '@/utils/request'

export function listAssessmentRecord(query) {
  return request({
    url: '/health/assessmentRecord/list',
    method: 'get',
    params: query
  })
}

export function getAssessmentRecord(recordId) {
  return request({
    url: '/health/assessmentRecord/' + recordId,
    method: 'get'
  })
}
