class CreateDailyMetrics < ActiveRecord::Migration[8.1]
  def change
    create_table :daily_metrics, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.references :website, type: :uuid, null: false, index: false, foreign_key: { on_delete: :cascade }
      t.date :date, null: false
      t.bigint :impressions, null: false
      t.bigint :clicks, null: false
      t.decimal :average_position, precision: 8, scale: 4, null: false
      t.timestamps

      t.check_constraint "impressions >= 0", name: "daily_metrics_impressions_non_negative"
      t.check_constraint "clicks >= 0", name: "daily_metrics_clicks_non_negative"
      t.check_constraint "clicks <= impressions", name: "daily_metrics_clicks_within_impressions"
      t.check_constraint "average_position >= 1", name: "daily_metrics_position_at_least_one"
    end

    add_index :daily_metrics, [ :website_id, :date ], unique: true
  end
end
