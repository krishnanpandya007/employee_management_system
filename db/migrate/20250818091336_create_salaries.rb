class CreateSalaries < ActiveRecord::Migration[8.0]
  def change
    create_table :salaries do |t|
      t.float :base_salary
      t.float :allowances
      t.float :deductions
      t.integer :year
      t.integer :month
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :salaries, [:user_id, :year, :month], unique: true
  end
end
