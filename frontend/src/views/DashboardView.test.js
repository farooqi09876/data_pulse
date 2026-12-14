import { flushPromises, mount } from '@vue/test-utils'
import { createPinia, setActivePinia } from 'pinia'
import { beforeEach, describe, expect, test, vi } from 'vitest'
import { createMemoryHistory, createRouter } from 'vue-router'
import { websitesApi } from '../api'
import { useWebsitesStore } from '../stores/websites'
import DashboardView from './DashboardView.vue'

vi.mock('../api', () => ({
  websitesApi: { list: vi.fn(), analytics: vi.fn(), metrics: vi.fn() },
}))

vi.mock('vue-chartjs', () => ({ Line: { template: '<canvas />' } }))

const website = { id: 'shop', name: 'Example Shop', url: 'https://shop.example.com/' }
const daily = [
  { date: '2026-11-01', impressions: 1000, clicks: 50, ctr: 5, average_position: 8.2 },
  { date: '2026-11-03', impressions: 1500, clicks: 90, ctr: 6, average_position: 6.2 },
]

function mockPerformance(records, totals) {
  websitesApi.analytics.mockResolvedValue({ data: { totals, reported_days: records.length, daily: records } })
  websitesApi.metrics.mockResolvedValue({
    data: records,
    meta: { page: 1, limit: 10, count: records.length, pages: 1 },
  })
}

async function mountDashboard() {
  const pinia = createPinia()
  setActivePinia(pinia)
  const router = createRouter({
    history: createMemoryHistory(),
    routes: [{ path: '/', name: 'dashboard', component: DashboardView }],
  })
  router.push('/')
  await router.isReady()

  const wrapper = mount(DashboardView, { global: { plugins: [pinia, router] } })
  await useWebsitesStore().load()
  await flushPromises()
  return wrapper
}

function findButton(wrapper, text) {
  return wrapper.findAll('button').find((button) => button.text() === text)
}

describe('DashboardView', () => {
  beforeEach(() => {
    vi.resetAllMocks()
    websitesApi.list.mockResolvedValue({ data: [website] })
    mockPerformance(daily, { impressions: 2500, clicks: 140, ctr: 5.6, average_position: 7 })
  })

  test('shows totals, daily records and missing days', async () => {
    const wrapper = await mountDashboard()

    expect(wrapper.get('h1').text()).toBe('Example Shop')
    expect(wrapper.text()).toContain('2,500')
    expect(wrapper.text()).toContain('5.60%')
    expect(wrapper.findAll('tbody tr')).toHaveLength(2)
    expect(wrapper.text()).toContain('Not reported (1 day)')
  })

  test('shows an empty state when there is no data', async () => {
    mockPerformance([], { impressions: 0, clicks: 0, ctr: null, average_position: null })
    const wrapper = await mountDashboard()

    expect(wrapper.text()).toContain('No performance data yet')
    expect(wrapper.find('table').exists()).toBe(false)
  })

  test('shows an API error and recovers on retry', async () => {
    websitesApi.analytics.mockRejectedValueOnce(new Error('Something went wrong.'))
    const wrapper = await mountDashboard()
    expect(wrapper.get('[role="alert"]').text()).toContain('Something went wrong.')

    await findButton(wrapper, 'Try again').trigger('click')
    await flushPromises()

    expect(wrapper.find('[role="alert"]').exists()).toBe(false)
    expect(wrapper.text()).toContain('2,500')
  })

  test('reloads the data when the date range changes', async () => {
    const wrapper = await mountDashboard()
    mockPerformance([daily[0]], { impressions: 1000, clicks: 50, ctr: 5, average_position: 8.2 })

    await findButton(wrapper, 'Custom').trigger('click')
    const [from, to] = wrapper.findAll('input[type="date"]')
    await from.setValue('2026-11-01')
    await to.setValue('2026-11-02')
    await wrapper.get('form').trigger('submit')
    await flushPromises()

    const range = { start_date: '2026-11-01', end_date: '2026-11-02' }
    expect(websitesApi.analytics).toHaveBeenLastCalledWith('shop', range)
    expect(websitesApi.metrics).toHaveBeenLastCalledWith('shop', range)
    expect(wrapper.findAll('tbody tr')).toHaveLength(1)
  })
})
