<script setup>
import { computed } from 'vue'

const WIDTH = 120
const HEIGHT = 32

const props = defineProps({
  values: { type: Array, required: true },
  reverse: Boolean,
})

const path = computed(() => {
  const reported = props.values.filter((value) => value != null)
  const min = Math.min(...reported)
  const range = Math.max(...reported) - min || 1
  const step = WIDTH / Math.max(props.values.length - 1, 1)
  let previous = null

  return props.values
    .map((value, index) => {
      const command = previous == null ? 'M' : 'L'
      previous = value
      if (value == null) return ''

      const share = (value - min) / range
      const y = (props.reverse ? share : 1 - share) * HEIGHT
      return `${command}${(index * step).toFixed(1)} ${y.toFixed(1)}`
    })
    .join('')
})
</script>

<template>
  <svg :viewBox="`0 -2 ${WIDTH} ${HEIGHT + 4}`" preserveAspectRatio="none">
    <path
      :d="path"
      fill="none"
      stroke="currentColor"
      stroke-width="1.75"
      stroke-linecap="round"
      stroke-linejoin="round"
      vector-effect="non-scaling-stroke"
    />
  </svg>
</template>
