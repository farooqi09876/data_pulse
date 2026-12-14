<script setup>
import { computed } from 'vue'
import Sparkline from './Sparkline.vue'

const props = defineProps({
  metric: { type: Object, required: true },
  value: { type: Number, default: null },
  records: { type: Array, required: true },
  selected: Boolean,
})
defineEmits(['select'])

const trend = computed(() => props.records.map((record) => record[props.metric.key]))
</script>

<template>
  <button
    type="button"
    class="group relative min-w-0 cursor-pointer px-4 pt-4 pb-4 text-left -outline-offset-2! transition-colors sm:px-5"
    :class="selected ? 'bg-surface' : 'bg-subtle hover:bg-surface'"
    @click="$emit('select')"
  >
    <span v-if="selected" class="absolute inset-x-0 top-0 h-0.75 bg-brand" />
    <span class="block truncate font-medium" :class="selected ? 'text-brand-dark' : 'text-muted'">
      {{ metric.label }}
    </span>
    <span class="mt-1 block text-[1.625rem] leading-9 font-semibold tracking-tight sm:text-[2rem] sm:leading-10">
      {{ metric.format(value) }}
    </span>
    <Sparkline
      :values="trend"
      :reverse="metric.lowerIsBetter"
      class="mt-3 hidden h-6 w-full transition-colors sm:block"
      :class="selected ? 'text-brand' : 'text-field group-hover:text-brand'"
    />
  </button>
</template>
