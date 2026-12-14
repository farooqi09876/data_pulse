require "test_helper"

class PerformanceDataTest < ActionDispatch::IntegrationTest
  setup do
    @website = create(:website)
    @headers = auth_headers(@website.user)
    @path = "/api/v1/websites/#{@website.id}"
    (1..5).each { |day| create(:daily_metric, website: @website, date: Date.new(2026, 11, day)) }
  end

  test "imports a CSV file" do
    post "#{@path}/imports", headers: @headers, params: { file: csv_file("2026-11-05,100,5,8.2", "2026-11-06,100,5,8.2") }

    assert_response :ok
    assert_equal({ "inserted" => 1, "updated" => 1, "rejected" => 0, "errors" => [] }, json["data"])
  end

  test "rejects an invalid CSV file" do
    post "#{@path}/imports", headers: @headers, params: { file: csv_file("1", header: "date") }

    assert_response :unprocessable_content
    assert_equal "invalid_file", json["error"]["code"]
  end

  test "paginates daily metrics" do
    get "#{@path}/metrics", headers: @headers, params: { page: 2, limit: 2 }

    assert_response :ok
    assert_equal %w[2026-11-03 2026-11-02], json["data"].pluck("date")
    assert_equal({ "page" => 2, "limit" => 2, "count" => 5, "pages" => 3 }, json["meta"])
  end

  test "filters analytics by date range" do
    get "#{@path}/analytics", headers: @headers, params: { start_date: "2026-11-02", end_date: "2026-11-03" }

    assert_response :ok
    assert_equal 2000, json["data"]["totals"]["impressions"]
    assert_equal %w[2026-11-02 2026-11-03], json["data"]["daily"].pluck("date")
  end

  test "rejects an invalid date range" do
    [
      { start_date: "2026-11-05", end_date: "2026-11-01" },
      { start_date: "2026-02-30" },
      { end_date: "9999999-01-01" }
    ].each do |dates|
      get "#{@path}/analytics", headers: @headers, params: dates

      assert_response :unprocessable_content
      assert_equal "invalid_date_range", json["error"]["code"]
    end
  end
end
