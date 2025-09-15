class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.references :brand, null: false, foreign_key: true
      t.string :name
      t.string :email
      t.string :phone
      t.string :role
      t.string :password_digest

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
