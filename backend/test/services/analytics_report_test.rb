require "test_helper"

class AnalyticsReportTest < ActiveSupport::TestCase
  setup { @website = create(:website) }

  test "calculates CTR and weighted average position" do
    add_metric("2026-11-01", 1000, 50, 8.2)
    add_metric("2026-11-02", 1250, 75, 7.5)
    add_metric("2026-11-03", 1100, 66, 6.8)
    add_metric("2026-11-04", 1500, 90, 6.2)
    add_metric("2026-11-05", 1800, 126, 5.4)

    assert_equal({ impressions: 6650, clicks: 407, ctr: 6.12, average_position: 6.63 }, report[:totals])
  end

  test "returns null ratios for an empty dataset" do
    assert_equal({ impressions: 0, clicks: 0, ctr: nil, average_position: nil }, report[:totals])
    assert_empty report[:daily]
  end

  test "returns null ratios when impressions are zero" do
    add_metric("2026-11-01", 0, 0, 7)

    assert_equal({ impressions: 0, clicks: 0, ctr: nil, average_position: nil }, report[:totals])
  end

  test "does not add records for missing dates" do
    add_metric("2026-11-01", 100, 10, 4)
    add_metric("2026-11-04", 100, 10, 4)

    assert_equal 2, report[:daily].size
  end

  private

  def report
    AnalyticsReport.new(@website.daily_metrics).call
  end

  def add_metric(date, impressions, clicks, average_position)
    create(:daily_metric, website: @website, date: date, impressions: impressions,
      clicks: clicks, average_position: average_position)
  end
end
