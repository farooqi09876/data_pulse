<script setup>
import { CalendarX, ChartLine, ExternalLink, Globe, Upload } from '@lucide/vue'
import { computed, ref } from 'vue'
import { useRouter } from 'vue-router'
import BaseButton from '../components/BaseButton.vue'
import DashboardSkeleton from '../components/DashboardSkeleton.vue'
import EmptyState from '../components/EmptyState.vue'
import FilterBar from '../components/FilterBar.vue'
import ImportDialog from '../components/ImportDialog.vue'
import KpiTile from '../components/KpiTile.vue'
import MessageStrip from '../components/MessageStrip.vue'
import MetricsTable from '../components/MetricsTable.vue'
import PageHeader from '../components/PageHeader.vue'
import PerformanceChart from '../components/PerformanceChart.vue'
import WebsiteIcon from '../components/WebsiteIcon.vue'
import { usePerformance } from '../composables/usePerformance'
import { useSelectedWebsite } from '../composables/useSelectedWebsite'
import { useThemeStore } from '../stores/theme'
import { useWebsitesStore } from '../stores/websites'
import { addMissingDates } from '../utils/dates'
import { formatDate, formatHost } from '../utils/format'
import { METRICS } from '../utils/metrics'

const router = useRouter()
const store = useWebsitesStore()
const theme = useThemeStore()
const website = useSelectedWebsite()
const websiteId = computed(() => website.value?.id)
const selectedKey = ref(METRICS[0].key)
const importing = ref(false)

const { filters, analytics, metrics, loading, errorMessage, load, changePage, applyFilters } =
  usePerformance(websiteId)

const selectedMetric = computed(() => METRICS.find((metric) => metric.key === selectedKey.value))
const daily = computed(() => analytics.value?.daily ?? [])
const timeline = computed(() => addMissingDates(daily.value))
const maxImpressions = computed(() => Math.max(1, ...daily.value.map((record) => record.impressions)))
const isFiltered = computed(() => Boolean(filters.value.start_date || filters.value.end_date))
</script>

<template>
  <main>
    <PageHeader :title="website?.name ?? 'Performance'">
      <template v-if="website" #media><WebsiteIcon :website="website" size="large" /></template>
      <template v-if="website">
        <a
          :href="website.url"
          target="_blank"
          rel="noopener noreferrer"
          class="inline-flex min-w-0 items-center gap-1.5 text-brand-dark wrap-anywhere hover:underline"
        >
          {{ formatHost(website.url) }} <ExternalLink class="size-3.5" />
        </a>
        <span v-if="daily.length">
          {{ formatDate(daily[0].date) }} to {{ formatDate(daily.at(-1).date) }}, {{ analytics.reported_days }} reported days
        </span>
      </template>
      <template v-else>Search performance of your websites</template>
      <template v-if="website" #actions>
        <BaseButton variant="primary" @click="importing = true"><Upload /> Import CSV</BaseButton>
      </template>
    </PageHeader>

    <div class="page space-y-5 pt-5 pb-10">
      <FilterBar v-if="website" @apply="applyFilters" />

      <MessageStrip v-if="store.errorMessage || errorMessage">
        {{ store.errorMessage || errorMessage }}
        <template #action>
          <BaseButton variant="plain" @click="store.errorMessage ? store.load() : load()">Try again</BaseButton>
        </template>
      </MessageStrip>

      <DashboardSkeleton v-if="store.loading || (loading && !analytics)" />

      <EmptyState v-else-if="!website && !store.errorMessage" title="Add a website to get started" :icon="Globe">
        Once a website is registered, you can import its search data and follow its performance here.
        <template #action>
          <BaseButton variant="primary" @click="router.push({ name: 'websites' })">Go to websites</BaseButton>
        </template>
      </EmptyState>

      <EmptyState
        v-else-if="analytics && daily.length === 0 && isFiltered"
        title="No data in this date range"
        :icon="CalendarX"
      >
        Nothing was reported for these dates. Choose a different range or select All time.
      </EmptyState>

      <EmptyState v-else-if="analytics && daily.length === 0" title="No performance data yet" :icon="ChartLine">
        Import a CSV file with daily impressions, clicks and positions to fill this dashboard.
        <template #action>
          <BaseButton variant="primary" @click="importing = true">Import CSV</BaseButton>
        </template>
      </EmptyState>

      <div v-else-if="analytics" class="space-y-5 transition-opacity" :class="{ 'opacity-60': loading }">
        <section class="card overflow-hidden">
          <div class="grid grid-cols-2 gap-px border-b border-line bg-line lg:grid-cols-4">
            <KpiTile
              v-for="metric in METRICS"
              :key="metric.key"
              :metric="metric"
              :value="analytics.totals[metric.key]"
              :records="timeline"
              :selected="metric.key === selectedKey"
              @select="selectedKey = metric.key"
            />
          </div>
          <PerformanceChart :key="theme.theme" :metric="selectedMetric" :records="timeline" />
        </section>
        <MetricsTable
          :records="metrics.data"
          :meta="metrics.meta"
          :max-impressions="maxImpressions"
          @change-page="changePage"
        />
      </div>
    </div>

    <ImportDialog v-if="importing" :website="website" @close="importing = false" @imported="load" />
  </main>
</template>
