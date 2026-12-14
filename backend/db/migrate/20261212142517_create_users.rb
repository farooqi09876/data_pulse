class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :encrypted_password, null: false
      t.timestamps

      t.check_constraint "email = lower(email)", name: "users_email_lowercase"
    end
  end
end
