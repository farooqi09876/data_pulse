class AnalyticsReport
  def initialize(metrics)
    @metrics = metrics
  end

  def call
    daily = DailyMetricResource.new(@metrics.order(:date)).to_h

    { totals: totals, reported_days: daily.size, daily: daily }
  end

  private

  def totals
    impressions = @metrics.sum(:impressions)
    clicks = @metrics.sum(:clicks)

    {
      impressions: impressions.to_i,
      clicks: clicks.to_i,
      ctr: DailyMetric.calculate_ctr(clicks, impressions),
      average_position: weighted_average_position(impressions)
    }
  end

  def weighted_average_position(impressions)
    return nil if impressions.zero?

    (@metrics.sum("average_position * impressions") / impressions).round(2).to_f
  end
end
