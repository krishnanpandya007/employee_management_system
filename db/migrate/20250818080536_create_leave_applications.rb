class CreateLeaveApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :leave_applications do |t|
      t.string :category
      t.text :description
      t.string :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
