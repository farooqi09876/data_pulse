function toIsoDate(date) {
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${date.getFullYear()}-${month}-${day}`
}

export function lastDays(count) {
  const start = new Date()
  const end = toIsoDate(start)
  start.setDate(start.getDate() - count + 1)
  return { start_date: toIsoDate(start), end_date: end }
}

export function addMissingDates(daily) {
  if (daily.length === 0) return []

  const recordsByDate = new Map(daily.map((record) => [record.date, record]))
  const timeline = []
  const current = new Date(daily[0].date)
  const last = new Date(daily.at(-1).date)

  while (current <= last) {
    const date = current.toISOString().slice(0, 10)
    timeline.push(recordsByDate.get(date) ?? { date, missing: true })
    current.setUTCDate(current.getUTCDate() + 1)
  }

  return timeline
}
