# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_12_143328) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "daily_metrics", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "website_id", null: false
    t.date "date", null: false
    t.bigint "impressions", null: false
    t.bigint "clicks", null: false
    t.decimal "average_position", precision: 8, scale: 4, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["website_id", "date"], name: "index_daily_metrics_on_website_id_and_date", unique: true
    t.check_constraint "average_position >= 1::numeric", name: "daily_metrics_position_at_least_one"
    t.check_constraint "clicks <= impressions", name: "daily_metrics_clicks_within_impressions"
    t.check_constraint "clicks >= 0", name: "daily_metrics_clicks_non_negative"
    t.check_constraint "impressions >= 0", name: "daily_metrics_impressions_non_negative"
  end

  create_table "jwt_denylist", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "jti", null: false
    t.datetime "exp", null: false
    t.index ["jti"], name: "index_jwt_denylist_on_jti", unique: true
  end

  create_table "users", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.check_constraint "email::text = lower(email::text)", name: "users_email_lowercase"
  end

  create_table "websites", id: :uuid, default: -> { "uuidv7()" }, force: :cascade do |t|
    t.uuid "user_id", null: false
    t.string "name", null: false
    t.string "url", null: false
    t.string "normalized_url", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "normalized_url"], name: "index_websites_on_user_id_and_normalized_url", unique: true
  end

  add_foreign_key "daily_metrics", "websites", on_delete: :cascade
  add_foreign_key "websites", "users", on_delete: :cascade
end
