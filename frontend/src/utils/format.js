const numberFormat = new Intl.NumberFormat('en')
const compactFormat = new Intl.NumberFormat('en', { notation: 'compact' })
const dateFormat = new Intl.DateTimeFormat('en', { dateStyle: 'medium', timeZone: 'UTC' })
const shortDateFormat = new Intl.DateTimeFormat('en', { month: 'short', day: 'numeric', timeZone: 'UTC' })
const weekdayFormat = new Intl.DateTimeFormat('en', { weekday: 'short', timeZone: 'UTC' })

export const NO_VALUE = '–'

export function formatNumber(value) {
  return value == null ? NO_VALUE : numberFormat.format(value)
}

export function formatCompact(value) {
  return compactFormat.format(value)
}

export function formatPercent(value) {
  return value == null ? NO_VALUE : `${value.toFixed(2)}%`
}

export function formatPosition(value) {
  return value == null ? NO_VALUE : value.toFixed(2)
}

export function formatDate(value) {
  return dateFormat.format(new Date(value))
}

export function formatShortDate(value) {
  return shortDateFormat.format(new Date(value))
}

export function formatWeekday(value) {
  return weekdayFormat.format(new Date(value))
}

export function formatHost(url) {
  return url.replace(/^https?:\/\//, '').replace(/\/$/, '')
}
