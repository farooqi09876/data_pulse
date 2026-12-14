class CreateJwtDenylist < ActiveRecord::Migration[8.1]
  def change
    create_table :jwt_denylist, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.string :jti, null: false, index: { unique: true }
      t.datetime :exp, null: false
    end
  end
end
