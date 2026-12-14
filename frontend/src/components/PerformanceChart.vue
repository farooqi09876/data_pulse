<script setup>
import { CategoryScale, Chart, Filler, LinearScale, LineElement, PointElement, Tooltip } from 'chart.js'
import { computed } from 'vue'
import { Line } from 'vue-chartjs'
import { crosshairPlugin, reportingStripPlugin, STRIP_SPACE } from '../utils/chartPlugins'
import { useThemeStore } from '../stores/theme'
import { themeColor } from '../utils/colors'
import { formatDate, formatShortDate, formatWeekday } from '../utils/format'

Chart.register(CategoryScale, Filler, LinearScale, LineElement, PointElement, Tooltip)
Chart.defaults.font.family = '"IBM Plex Sans Variable", sans-serif'

const props = defineProps({
  metric: { type: Object, required: true },
  records: { type: Array, required: true },
})

const theme = useThemeStore()
const plugins = [reportingStripPlugin(() => props.records), crosshairPlugin]
const values = computed(() => props.records.map((record) => record[props.metric.key] ?? null))
const missingDays = computed(() => props.records.filter((record) => record.missing).length)

const chartData = computed(() => ({
  labels: props.records.map((record) => formatShortDate(record.date)),
  datasets: [
    {
      data: values.value,
      borderColor: themeColor('brand'),
      backgroundColor: `${themeColor('brand')}17`,
      borderWidth: 2,
      borderJoinStyle: 'round',
      fill: !props.metric.lowerIsBetter,
      pointRadius: values.value.map((_value, index, all) => (all[index - 1] ?? all[index + 1] ?? null) === null ? 4 : 0),
      pointBackgroundColor: themeColor('brand'),
      pointBorderColor: themeColor('surface'),
      pointBorderWidth: 2,
      pointHoverRadius: 6,
      pointHoverBorderWidth: 2,
    },
  ],
}))

const options = computed(() => ({
  responsive: true,
  maintainAspectRatio: false,
  animation: false,
  interaction: { mode: 'index', intersect: false },
  plugins: {
    tooltip: {
      backgroundColor: themeColor('shell'),
      borderColor: themeColor('line'),
      borderWidth: theme.isDark ? 1 : 0,
      padding: 12,
      cornerRadius: 6,
      displayColors: false,
      titleFont: { weight: 400 },
      bodyFont: { size: 16, weight: 600 },
      callbacks: {
        title: ([item]) => {
          const { date } = props.records[item.dataIndex]
          return `${formatWeekday(date)}, ${formatDate(date)}`
        },
        label: (item) => props.metric.format(item.raw),
      },
    },
  },
  scales: {
    x: {
      offset: true,
      border: { color: themeColor('line') },
      grid: { display: false },
      ticks: { color: themeColor('muted'), maxTicksLimit: 9, maxRotation: 0, autoSkipPadding: 16, padding: STRIP_SPACE + 6 },
    },
    y: {
      reverse: props.metric.lowerIsBetter,
      beginAtZero: !props.metric.lowerIsBetter,
      border: { display: false },
      grid: { color: themeColor('line') },
      ticks: { color: themeColor('muted'), maxTicksLimit: 6, padding: 8, callback: (value) => props.metric.formatAxis(value) },
    },
  },
}))
</script>

<template>
  <div class="p-4 sm:p-5">
    <header class="mb-5 flex flex-wrap items-baseline justify-between gap-x-6 gap-y-2">
      <div>
        <h2 class="text-base font-semibold tracking-tight">{{ metric.label }} by day</h2>
        <p class="text-muted">{{ metric.description }}</p>
      </div>
      <ul class="flex gap-4 text-xs text-muted">
        <li class="flex items-center gap-1.5">
          <span class="h-2 w-3 bg-brand" /> Reported
        </li>
        <li v-if="missingDays" class="flex items-center gap-1.5">
          <span class="h-2 w-3 border border-field" />
          Not reported ({{ missingDays }} {{ missingDays === 1 ? 'day' : 'days' }})
        </li>
      </ul>
    </header>
    <div class="h-72 sm:h-88">
      <Line
        :data="chartData"
        :options="options"
        :plugins="plugins"
      />
    </div>
  </div>
</template>
