<script setup>
import { LoaderCircle } from '@lucide/vue'

defineProps({
  variant: { type: String, default: 'secondary' },
  type: { type: String, default: 'button' },
  loading: Boolean,
  disabled: Boolean,
})

const styles = {
  primary: 'border-brand bg-brand text-surface hover:border-brand-dark hover:bg-brand-dark',
  secondary: 'border-field bg-surface text-ink hover:border-ink',
  plain: 'border-transparent text-ink hover:bg-ink/5',
  danger: 'border-negative bg-negative text-surface hover:opacity-90',
}
</script>

<template>
  <button
    :type="type"
    :disabled="loading || disabled"
    :class="styles[variant]"
    class="inline-flex h-9 cursor-pointer items-center justify-center gap-2 rounded-md border px-4 font-semibold whitespace-nowrap transition-colors disabled:pointer-events-none disabled:opacity-45 [&_svg]:size-4"
  >
    <LoaderCircle v-if="loading" class="animate-spin" />
    <slot />
  </button>
</template>
