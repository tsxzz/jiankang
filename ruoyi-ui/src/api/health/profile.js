import request from '@/utils/request'

export function listHealthProfile(query) {
  return request({
    url: '/health/profile/list',
    method: 'get',
    params: query
  })
}

export function getHealthProfile(profileId) {
  return request({
    url: '/health/profile/' + profileId,
    method: 'get'
  })
}

export function addHealthProfile(data) {
  return request({
    url: '/health/profile',
    method: 'post',
    data: data
  })
}

export function updateHealthProfile(data) {
  return request({
    url: '/health/profile',
    method: 'put',
    data: data
  })
}

export function delHealthProfile(profileIds) {
  return request({
    url: '/health/profile/' + profileIds,
    method: 'delete'
  })
}
