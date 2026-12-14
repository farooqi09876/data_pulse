const BASE_URL = '/api/v1'

let token = null
let onUnauthorized = () => {}

export class ApiError extends Error {
  constructor(message, status = 0, details = {}) {
    super(message)
    this.status = status
    this.details = details
  }
}

export function setToken(value) {
  token = value
}

export function setUnauthorizedHandler(handler) {
  onUnauthorized = handler
}

export async function request(path, { method = 'GET', body } = {}) {
  const headers = { Accept: 'application/json' }
  if (token) headers.Authorization = `Bearer ${token}`

  const isFile = body instanceof FormData
  if (body && !isFile) headers['Content-Type'] = 'application/json'

  let response
  try {
    response = await fetch(BASE_URL + path, {
      method,
      headers,
      body: body && !isFile ? JSON.stringify(body) : body,
    })
  } catch {
    throw new ApiError("Can't reach the server right now. Is your internet working?")
  }

  if (response.status === 204) return null

  const json = await response.json().catch(() => ({}))
  if (response.ok) return json

  if (response.status === 401 && token) onUnauthorized()

  const message = json.error?.message ?? 'Something went wrong, please try again'
  throw new ApiError(message, response.status, json.error?.details)
}
