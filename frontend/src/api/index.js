import { request } from './client'

function query(params) {
  const filled = Object.entries(params).filter(([, value]) => value)
  return filled.length ? `?${new URLSearchParams(filled)}` : ''
}

export const authApi = {
  register: (user) => request('/auth/register', { method: 'POST', body: { user } }),
  login: (user) => request('/auth/login', { method: 'POST', body: { user } }),
  logout: () => request('/auth/logout', { method: 'POST' }),
}

export const websitesApi = {
  list: () => request('/websites'),
  create: (website) => request('/websites', { method: 'POST', body: { website } }),
  update: (id, website) => request(`/websites/${id}`, { method: 'PATCH', body: { website } }),
  remove: (id) => request(`/websites/${id}`, { method: 'DELETE' }),
  analytics: (id, filters) => request(`/websites/${id}/analytics${query(filters)}`),
  metrics: (id, filters) => request(`/websites/${id}/metrics${query(filters)}`),
  importCsv: (id, file) => {
    const body = new FormData()
    body.append('file', file)
    return request(`/websites/${id}/imports`, { method: 'POST', body })
  },
}
