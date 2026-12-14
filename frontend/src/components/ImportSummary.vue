<script setup>
import { computed } from 'vue'
import MessageStrip from './MessageStrip.vue'

const props = defineProps({ result: { type: Object, required: true } })

const counts = computed(() => [
  { label: 'Inserted', value: props.result.inserted, style: 'text-positive' },
  { label: 'Updated', value: props.result.updated, style: 'text-brand-dark' },
  { label: 'Rejected', value: props.result.rejected, style: 'text-negative' },
])

const status = computed(() => {
  if (props.result.rejected === 0) return { type: 'success', text: 'Done, every row went in' }
  if (props.result.inserted + props.result.updated === 0) return { type: 'error', text: 'Nothing imported. Have a look at the rows below.' }
  return { type: 'warning', text: 'Some rows were skiped. Fix the ones below and import again' }
})
</script>

<template>
  <div class="space-y-4">
    <MessageStrip :type="status.type">{{ status.text }}</MessageStrip>
    <dl class="grid grid-cols-3 divide-x divide-line rounded-lg border border-line">
      <div v-for="count in counts" :key="count.label" class="flex flex-col-reverse px-4 py-3">
        <dt class="text-muted">{{ count.label }}</dt>
        <dd class="text-2xl font-semibold" :class="count.value ? count.style : 'text-muted'">{{ count.value }}</dd>
      </div>
    </dl>
    <div v-if="result.errors.length" class="max-h-52 overflow-y-auto rounded-lg border border-line">
      <table class="w-full text-left">
        <thead>
          <tr>
            <th class="table-head sticky top-0">Line</th>
            <th class="table-head sticky top-0 w-full">Reason</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="error in result.errors" :key="error.line" class="last:[&>td]:border-0">
            <td class="table-cell align-top font-medium tabular-nums">{{ error.line }}</td>
            <td class="table-cell">{{ error.messages.join('. ') }}</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>
