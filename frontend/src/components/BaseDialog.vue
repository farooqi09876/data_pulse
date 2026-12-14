<script setup>
import { X } from '@lucide/vue'
import { onMounted, useTemplateRef } from 'vue'

defineProps({
  title: { type: String, required: true },
  subtitle: { type: String, default: '' },
})
defineEmits(['close'])

const dialog = useTemplateRef('dialog')

onMounted(() => dialog.value.showModal())
</script>

<template>
  <dialog
    ref="dialog"
    class="m-auto w-[min(34rem,calc(100vw-2rem))] rounded-lg bg-surface text-ink opacity-100 shadow-float transition-[opacity,translate] duration-200 backdrop:bg-shell/60 starting:translate-y-2 starting:opacity-0"
    @cancel.prevent="$emit('close')"
  >
    <header class="flex items-start justify-between gap-4 px-6 pt-5">
      <div class="min-w-0">
        <h2 class="text-lg font-semibold tracking-tight">{{ title }}</h2>
        <p v-if="subtitle" class="truncate text-muted">{{ subtitle }}</p>
      </div>
      <button
        type="button"
        aria-label="Close dialog"
        class="-mr-2 flex size-8 shrink-0 cursor-pointer items-center justify-center rounded-md text-muted hover:bg-page hover:text-ink"
        @click="$emit('close')"
      >
        <X class="size-4" />
      </button>
    </header>
    <slot />
  </dialog>
</template>
