class AddDetailsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :name, :string
    add_column :users, :age, :integer
    add_column :users, :designation, :string
    add_column :users, :gender, :string
    add_column :users, :employement_type, :string
    add_column :users, :joined_at, :date
    add_column :users, :work_experience, :string
    add_column :users, :float, :string
    # add_reference :users, :department, null: false, foreign_key: true
  end
end
