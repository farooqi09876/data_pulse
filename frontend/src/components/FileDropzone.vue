<script setup>
import { FileSpreadsheet, UploadCloud } from '@lucide/vue'
import { ref } from 'vue'

const file = defineModel({ type: Object })
const dragging = ref(false)

function drop(event) {
  dragging.value = false
  file.value = event.dataTransfer.files[0] ?? file.value
}

function select(event) {
  file.value = event.target.files[0] ?? file.value
  event.target.value = ''
}
</script>

<template>
  <label
    class="flex cursor-pointer items-center gap-4 rounded-lg border border-dashed p-5 transition-colors has-focus-visible:outline-2 has-focus-visible:outline-offset-2 has-focus-visible:outline-brand"
    :class="dragging ? 'border-brand bg-brand-light' : 'border-field bg-subtle hover:border-brand'"
    @dragover.prevent="dragging = true"
    @dragleave="dragging = false"
    @drop.prevent="drop"
  >
    <span class="flex size-11 shrink-0 items-center justify-center rounded-lg bg-brand-light text-brand-dark">
      <component :is="file ? FileSpreadsheet : UploadCloud" class="size-5" />
    </span>
    <span class="min-w-0">
      <span class="block truncate font-semibold">{{ file ? file.name : 'Drop a CSV file here or browse' }}</span>
      <span class="text-muted">{{ file ? 'Choose a different file' : 'UTF-8, up to 2 MB' }}</span>
    </span>
    <input type="file" accept=".csv,text/csv" aria-label="CSV file" class="sr-only" @change="select" />
  </label>
</template>
