class CreateBrands < ActiveRecord::Migration[8.0]
  def change
    create_table :brands do |t|
      t.string :name
      t.string :contact_person
      t.string :contact_number
      t.string :email
      t.text :address
      t.string :pincode

      t.timestamps
    end
  end
end
