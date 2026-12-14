import { defineStore } from 'pinia'
import { ref } from 'vue'
import { websitesApi } from '../api'

export const useWebsitesStore = defineStore('websites', () => {
  const websites = ref([])
  const loading = ref(true)
  const errorMessage = ref('')

  async function load() {
    errorMessage.value = ''
    try {
      const { data } = await websitesApi.list()
      websites.value = data
    } catch (error) {
      errorMessage.value = error.message
    }
    loading.value = false
  }

  function reset() {
    websites.value = []
    loading.value = true
    errorMessage.value = ''
  }

  return { websites, loading, errorMessage, load, reset }
})
