import { themeColor } from './colors'

const STRIP_OFFSET = 8
const STRIP_HEIGHT = 8
const MIN_WIDTH_FOR_GAPS = 4

export const STRIP_SPACE = STRIP_OFFSET + STRIP_HEIGHT

export function reportingStripPlugin(getRecords) {
  return {
    id: 'reportingStrip',
    beforeDatasetsDraw({ ctx, chartArea }) {
      const records = getRecords()
      const dayWidth = chartArea.width / records.length
      const gap = dayWidth >= MIN_WIDTH_FOR_GAPS ? 1 : 0
      const top = chartArea.bottom + STRIP_OFFSET

      ctx.save()
      ctx.lineWidth = 1
      ctx.strokeStyle = themeColor('field')
      records.forEach((record, index) => {
        const left = chartArea.left + index * dayWidth

        if (record.missing) {
          ctx.fillStyle = themeColor('page')
          ctx.fillRect(left, chartArea.top, dayWidth, chartArea.height)
          ctx.strokeRect(left + 0.5, top + 0.5, Math.max(dayWidth - gap - 1, 0.5), STRIP_HEIGHT - 1)
        } else {
          ctx.fillStyle = themeColor('brand')
          ctx.fillRect(left, top, dayWidth - gap, STRIP_HEIGHT)
        }
      })
      ctx.restore()
    },
  }
}

export const crosshairPlugin = {
  id: 'crosshair',
  beforeDatasetsDraw({ ctx, chartArea, tooltip }) {
    if (!tooltip?.opacity) return
    ctx.save()
    ctx.strokeStyle = themeColor('field')
    ctx.beginPath()
    ctx.moveTo(tooltip.caretX, chartArea.top)
    ctx.lineTo(tooltip.caretX, chartArea.bottom)
    ctx.stroke()
    ctx.restore()
  },
}
