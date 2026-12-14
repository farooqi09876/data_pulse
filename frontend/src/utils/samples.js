export const SAMPLES = [
  {
    file: 'steady_growth.csv',
    name: 'Steady growth',
    description: 'Impressions and ranking improve over time',
    rows: 90,
  },
  {
    file: 'traffic_drop.csv',
    name: 'Traffic drop',
    description: 'A stable period followed by a loss of ranking and clicks',
    rows: 90,
  },
  {
    file: 'weekday_pattern.csv',
    name: 'Weekday pattern',
    description: 'Busy weekdays and quiet weekends',
    rows: 60,
  },
  {
    file: 'missing_days.csv',
    name: 'Missing days',
    description: 'Six days were not reported and appear as gaps in the chart',
    rows: 39,
  },
  {
    file: 'metrics_valid.csv',
    name: 'Small valid file',
    description: 'Five correct rows for a quick test',
    rows: 5,
  },
  {
    file: 'metrics_with_errors.csv',
    name: 'File with errors',
    description: 'Two valid rows and seven that are rejected with a reason',
    rows: 9,
  },
]

export function sampleUrl(sample) {
  return `/samples/${sample.file}`
}

export async function loadSampleFile(sample) {
  const response = await fetch(sampleUrl(sample))
  if (!response.ok) throw new Error('The sample file could not be loaded. Please try again.')
  return new File([await response.blob()], sample.file, { type: 'text/csv' })
}
