class CreateProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :profiles do |t|
      t.string :name
      t.integer :age
      t.references :designation, null: false, foreign_key: true
      t.references :department, null: false, foreign_key: true
      t.string :gender
      t.string :employement_type
      t.date :joined_at
      t.float :work_experience

      t.timestamps
    end
  end
end
