require "test_helper"

class CsvImporterTest < ActiveSupport::TestCase
  setup { @website = create(:website) }

  test "imports valid rows" do
    result = import("2026-11-01,1000,50,8.2", "2026-11-02,1250,75,7.5")

    assert_equal({ inserted: 2, updated: 0, rejected: 0, errors: [] }, result)
    assert_equal 2, @website.daily_metrics.count
  end

  test "ignores spaces around values" do
    result = import("2026-11-01 , 1000 , 50 , 8.2 ")

    assert_equal [ 1, 0 ], result.values_at(:inserted, :rejected)
  end

  test "updates existing dates instead of creating duplicates" do
    import("2026-11-01,1000,50,8.2")
    result = import("2026-11-01,2000,90,5.5", "2026-11-02,10,1,3")

    assert_equal [ 1, 1 ], result.values_at(:inserted, :updated)
    assert_equal 2, @website.daily_metrics.count
    assert_equal 2000, @website.daily_metrics.find_by(date: "2026-11-01").impressions
  end

  test "imports valid rows and reports rejected ones" do
    result = import("2026-11-01,1000,50,8.2", "", "2026-11-02,10,20,3", "2026-02-30,10,1,3")

    assert_equal [ 1, 2 ], result.values_at(:inserted, :rejected)
    assert_equal(
      [
        { line: 4, messages: [ "Clicks must not exceed impressions" ] },
        { line: 5, messages: [ "Date must be a valid date (YYYY-MM-DD)" ] }
      ],
      result[:errors]
    )
  end

  test "rejects a date repeated in the same file" do
    result = import("2026-11-01,1000,50,8.2", "2026-11-01,5,1,2")

    assert_equal [ 1, 1 ], result.values_at(:inserted, :rejected)
    assert_equal 1000, @website.daily_metrics.sole.impressions
  end

  test "rejects files without the required columns or rows" do
    [ nil, csv_file, csv_file("2026-11-01,5", header: "date,clicks") ].each do |file|
      assert_raises(CsvImporter::InvalidFile) { CsvImporter.new(@website, file).call }
    end
  end

  private

  def import(*rows)
    CsvImporter.new(@website, csv_file(*rows)).call
  end
end
