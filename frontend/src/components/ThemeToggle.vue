<script setup>
import { Moon, Sun } from '@lucide/vue'
import { computed } from 'vue'
import { useThemeStore } from '../stores/theme'

const theme = useThemeStore()
const label = computed(() => (theme.isDark ? 'Switch to light mode' : 'Switch to dark mode'))
</script>

<template>
  <button
    type="button"
    class="flex size-9 cursor-pointer items-center justify-center rounded-md transition-colors"
    :title="label"
    @click="theme.toggle"
  >
    <component :is="theme.isDark ? Sun : Moon" class="size-4" />
  </button>
</template>
