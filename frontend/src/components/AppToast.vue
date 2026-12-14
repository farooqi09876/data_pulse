<script setup>
import { CircleCheck, X } from '@lucide/vue'
import { watch } from 'vue'

const message = defineModel({ type: String })

watch(message, (text, _previous, onCleanup) => {
  if (!text) return
  const timer = setTimeout(() => (message.value = ''), 6000)
  onCleanup(() => clearTimeout(timer))
})
</script>

<template>
  <div class="pointer-events-none fixed inset-x-4 bottom-6 z-30 flex justify-center lg:left-68">
    <div
      v-if="message"
      class="pointer-events-auto flex animate-toast items-center gap-3 rounded-lg border border-white/10 bg-shell py-2 pr-2 pl-4 font-medium text-white shadow-float"
    >
      <CircleCheck class="size-4 text-signal" />
      {{ message }}
      <button
        type="button"
        class="cursor-pointer rounded p-1.5 text-white/70 hover:bg-shell-light hover:text-white"
        @click="message = ''"
      >
        <X class="size-4" />
      </button>
    </div>
  </div>
</template>
