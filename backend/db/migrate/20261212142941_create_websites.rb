class CreateWebsites < ActiveRecord::Migration[8.1]
  def change
    create_table :websites, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.references :user, type: :uuid, null: false, index: false, foreign_key: { on_delete: :cascade }
      t.string :name, null: false
      t.string :url, null: false
      t.string :normalized_url, null: false
      t.text :description
      t.timestamps
    end

    add_index :websites, [ :user_id, :normalized_url ], unique: true
  end
end
