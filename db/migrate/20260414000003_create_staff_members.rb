class CreateStaffMembers < ActiveRecord::Migration[7.1]
  def change
    create_table :staff_members do |t|
      t.references :salon,            null: false, foreign_key: true
      t.bigint     :user_id,          null: false   # references user_service user id
      t.string     :specialization,   null: false
      t.text       :bio
      t.integer    :experience_years
      t.boolean    :active,           null: false, default: true

      t.timestamps
    end

    add_index :staff_members, :user_id
    add_index :staff_members, [:salon_id, :user_id], unique: true
  end
end
