import { defineStore } from 'pinia'
import { computed, ref } from 'vue'

const STORAGE_KEY = 'datapulse-theme'

export const useThemeStore = defineStore('theme', () => {
  const theme = ref(document.documentElement.dataset.theme)
  const isDark = computed(() => theme.value === 'dark')

  function toggle() {
    const next = isDark.value ? 'light' : 'dark'
    document.documentElement.dataset.theme = next
    localStorage.setItem(STORAGE_KEY, next)
    theme.value = next
  }

  return { theme, isDark, toggle }
})
