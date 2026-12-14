<script setup>
import { reactive, ref } from 'vue'
import { lastDays } from '../utils/dates'
import BaseButton from './BaseButton.vue'

const CUSTOM = 'Custom'
const presets = [
  { label: '7 days', days: 7 },
  { label: '28 days', days: 28 },
  { label: '90 days', days: 90 },
  { label: 'All time', days: null },
  { label: CUSTOM },
]

const emit = defineEmits(['apply'])

const range = reactive({ start_date: '', end_date: '' })
const active = ref('All time')

function select({ label, days }) {
  active.value = label
  if (label === CUSTOM) return
  Object.assign(range, days ? lastDays(days) : { start_date: '', end_date: '' })
  emit('apply', { ...range })
}
</script>

<template>
  <form class="flex flex-wrap items-center gap-x-4 gap-y-3" @submit.prevent="emit('apply', { ...range })">
    <div
      class="flex h-9 rounded-md border border-line bg-surface p-0.75 shadow-card max-sm:w-full"
    >
      <button
        v-for="preset in presets"
        :key="preset.label"
        type="button"
        class="cursor-pointer rounded-sm px-1.5 font-medium whitespace-nowrap transition-colors max-sm:flex-1 sm:px-3"
        :class="active === preset.label ? 'bg-ink text-surface' : 'text-muted hover:text-ink'"
        @click="select(preset)"
      >
        {{ preset.label }}
      </button>
    </div>

    <div v-if="active === CUSTOM" class="flex flex-wrap items-center gap-x-3 gap-y-2 max-sm:w-full">
      <label class="flex items-center gap-2 text-muted max-sm:w-full">
        <span class="max-sm:w-10">From</span>
        <input v-model="range.start_date" type="date" class="field w-38 max-sm:flex-1" />
      </label>
      <label class="flex items-center gap-2 text-muted max-sm:w-full">
        <span class="max-sm:w-10">To</span>
        <input v-model="range.end_date" type="date" class="field w-38 max-sm:flex-1" />
      </label>
      <BaseButton type="submit" class="max-sm:w-full">Apply</BaseButton>
    </div>
  </form>
</template>
