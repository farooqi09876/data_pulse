<script setup>
import { CircleAlert, CircleCheck, TriangleAlert } from '@lucide/vue'

defineProps({ type: { type: String, default: 'error' } })

const variants = {
  error: { icon: CircleAlert, style: 'border-negative/30 bg-negative-light text-negative' },
  warning: { icon: TriangleAlert, style: 'border-critical/30 bg-critical-light text-critical' },
  success: { icon: CircleCheck, style: 'border-positive/30 bg-positive-light text-positive' },
}
</script>

<template>
  <div
    role="alert"
    :class="variants[type].style"
    class="flex flex-wrap items-center gap-x-3 gap-y-2 rounded-md border px-3 py-2.5 font-medium"
  >
    <component :is="variants[type].icon" class="size-4 shrink-0" />
    <span class="min-w-0 flex-1"><slot /></span>
    <slot name="action" />
  </div>
</template>
