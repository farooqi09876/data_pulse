import { computed } from 'vue'
import { useRoute } from 'vue-router'
import { useWebsitesStore } from '../stores/websites'

export function useSelectedWebsite() {
  const route = useRoute()
  const store = useWebsitesStore()

  return computed(() => store.websites.find(({ id }) => id === route.query.website) ?? store.websites[0] ?? null)
}
