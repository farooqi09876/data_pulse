import { ref, watch } from 'vue'
import { websitesApi } from '../api'

export function usePerformance(websiteId) {
  const filters = ref({ start_date: '', end_date: '' })
  const analytics = ref(null)
  const metrics = ref(null)
  const loading = ref(false)
  const errorMessage = ref('')
  let latestRequest = 0

  async function load() {
    const request = ++latestRequest
    loading.value = true
    errorMessage.value = ''
    try {
      const [analyticsResponse, metricsResponse] = await Promise.all([
        websitesApi.analytics(websiteId.value, filters.value),
        websitesApi.metrics(websiteId.value, filters.value),
      ])
      if (request !== latestRequest) return
      analytics.value = analyticsResponse.data
      metrics.value = metricsResponse
    } catch (error) {
      if (request !== latestRequest) return
      analytics.value = null
      errorMessage.value = error.message
    }
    loading.value = false
  }

  async function changePage(page) {
    try {
      metrics.value = await websitesApi.metrics(websiteId.value, { ...filters.value, page })
    } catch (error) {
      errorMessage.value = error.message
    }
  }

  function applyFilters(range) {
    filters.value = range
    load()
  }

  watch(
    websiteId,
    (id) => {
      analytics.value = null
      if (id) load()
    },
    { immediate: true },
  )

  return { filters, analytics, metrics, loading, errorMessage, load, changePage, applyFilters }
}
