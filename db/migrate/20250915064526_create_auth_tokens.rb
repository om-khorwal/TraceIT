class CreateAuthTokens < ActiveRecord::Migration[8.0]
  def change
    create_table :auth_tokens do |t|
      t.string :jti
      t.references :user, null: false, foreign_key: true
      t.boolean :revoked
      t.datetime :expires_at

      t.timestamps
    end
    add_index :auth_tokens, :jti
  end
end
