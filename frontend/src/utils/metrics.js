import { formatCompact, formatNumber, formatPercent, formatPosition } from './format'

export const METRICS = [
  {
    key: 'impressions',
    label: 'Impressions',
    description: 'Times the website appeared in search results',
    format: formatNumber,
    formatAxis: formatCompact,
  },
  {
    key: 'clicks',
    label: 'Clicks',
    description: 'Visits that came from search results',
    format: formatNumber,
    formatAxis: formatCompact,
  },
  {
    key: 'ctr',
    label: 'CTR',
    description: 'Click-through rate, the share of impressions that led to a click',
    format: formatPercent,
    formatAxis: (value) => `${value}%`,
  },
  {
    key: 'average_position',
    label: 'Average position',
    description: 'Ranking weighted by impressions, where 1 is the top result',
    format: formatPosition,
    formatAxis: (value) => String(value),
    lowerIsBetter: true,
  },
]
