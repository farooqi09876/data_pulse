require "test_helper"

class DailyMetricTest < ActiveSupport::TestCase
  test "rejects negative counts" do
    assert_not build(:daily_metric, impressions: -1).valid?
    assert_not build(:daily_metric, clicks: -1).valid?
  end

  test "rejects more clicks than impressions" do
    assert_not build(:daily_metric, impressions: 10, clicks: 11).valid?
  end

  test "rejects positions below one" do
    assert_not build(:daily_metric, average_position: 0).valid?
  end

  test "database prevents duplicate dates for a website" do
    metric = create(:daily_metric)
    duplicate = build(:daily_metric, website: metric.website, date: metric.date)

    assert_raises(ActiveRecord::RecordNotUnique) { duplicate.save!(validate: false) }
  end
end
