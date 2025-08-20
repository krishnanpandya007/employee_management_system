class RemoveFieldsFromUsers < ActiveRecord::Migration[8.0]
  def change
    remove_column :users, :name, :string
    remove_column :users, :age, :integer
    remove_column :users, :designation, :string
    remove_column :users, :gender, :string
    remove_column :users, :employement_type, :string
    remove_column :users, :joined_at, :string
    remove_column :users, :work_experience, :string

    remove_foreign_key :users, :departments
    remove_column :users, :department_id, :bigint
  end
end
