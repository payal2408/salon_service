class CreateSalons < ActiveRecord::Migration[7.1]
  def change
    create_table :salons do |t|
      t.string  :name,         null: false
      t.text    :description
      t.string  :address,      null: false
      t.string  :city,         null: false
      t.string  :state
      t.string  :zip_code
      t.string  :phone
      t.string  :email
      t.string  :website
      t.time    :opening_time
      t.time    :closing_time
      t.bigint  :owner_id,     null: false   # references user_service user id
      t.boolean :active,       null: false, default: true

      t.timestamps
    end

    add_index :salons, :owner_id
    add_index :salons, :city
    add_index :salons, :active
  end
end
