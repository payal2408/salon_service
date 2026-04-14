class CreateServices < ActiveRecord::Migration[7.1]
  def change
    create_table :services do |t|
      t.references :salon,     null: false, foreign_key: true
      t.string     :name,      null: false
      t.text       :description
      t.string     :category,  null: false
      t.integer    :duration_minutes, null: false
      t.decimal    :price,     precision: 10, scale: 2, null: false
      t.boolean    :active,    null: false, default: true

      t.timestamps
    end

    add_index :services, :category
    add_index :services, :active
  end
end
