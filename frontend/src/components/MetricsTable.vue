<script setup>
import { ChevronLeft, ChevronRight } from '@lucide/vue'
import { computed } from 'vue'
import { formatDate, formatNumber, formatPercent, formatPosition, formatShortDate, formatWeekday } from '../utils/format'
import BaseButton from './BaseButton.vue'

const props = defineProps({
  records: { type: Array, required: true },
  meta: { type: Object, required: true },
  maxImpressions: { type: Number, required: true },
})
defineEmits(['change-page'])

const firstRecord = computed(() => (props.meta.page - 1) * props.meta.limit + 1)
</script>

<template>
  <section class="card overflow-hidden">
    <header class="flex items-baseline gap-2 px-4 py-4 sm:px-5">
      <h2 class="text-base font-semibold tracking-tight">Daily records</h2>
      <span class="text-muted">{{ formatNumber(meta.count) }} days</span>
    </header>
    <div class="overflow-x-auto">
      <table class="w-full text-right tabular-nums">
        <thead>
          <tr class="border-t border-line">
            <th class="table-head pl-5 text-left">Date</th>
            <th class="table-head w-2/5 text-left max-sm:text-right">Impressions</th>
            <th class="table-head">Clicks</th>
            <th class="table-head">CTR</th>
            <th class="table-head pr-5"><span class="max-sm:hidden">Average position</span><span class="sm:hidden">Pos.</span></th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="record in records" :key="record.date" class="transition-colors hover:bg-brand-light/50">
            <td class="table-cell pl-5 text-left whitespace-nowrap">
              <span class="inline-block w-9 text-muted max-sm:hidden">{{ formatWeekday(record.date) }}</span>
              <span class="max-sm:hidden">{{ formatDate(record.date) }}</span>
              <span class="sm:hidden">{{ formatShortDate(record.date) }}</span>
            </td>
            <td class="table-cell">
              <span class="flex items-center gap-3 max-sm:justify-end">
                <span class="w-16 shrink-0">{{ formatNumber(record.impressions) }}</span>
                <span class="h-1.5 flex-1 max-sm:hidden">
                  <span
                    class="block h-full rounded-r-sm bg-brand/60"
                    :style="{ width: `${(record.impressions / maxImpressions) * 100}%` }"
                  />
                </span>
              </span>
            </td>
            <td class="table-cell">{{ formatNumber(record.clicks) }}</td>
            <td class="table-cell">{{ formatPercent(record.ctr) }}</td>
            <td class="table-cell pr-5">{{ formatPosition(record.average_position) }}</td>
          </tr>
        </tbody>
      </table>
    </div>
    <nav v-if="meta.pages > 1" class="flex items-center justify-between gap-3 px-4 py-3 sm:px-5">
      <span class="text-muted">{{ firstRecord }}–{{ firstRecord + records.length - 1 }} of {{ formatNumber(meta.count) }}</span>
      <span class="flex gap-2">
        <BaseButton :disabled="meta.page === 1" @click="$emit('change-page', meta.page - 1)">
          <ChevronLeft /> <span class="max-sm:hidden">Previous</span>
        </BaseButton>
        <BaseButton :disabled="meta.page === meta.pages" @click="$emit('change-page', meta.page + 1)">
          <span class="max-sm:hidden">Next</span> <ChevronRight />
        </BaseButton>
      </span>
    </nav>
  </section>
</template>
