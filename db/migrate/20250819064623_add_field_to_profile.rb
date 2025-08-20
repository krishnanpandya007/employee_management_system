class AddFieldToProfile < ActiveRecord::Migration[8.0]
  def change
    add_column :profiles, :phone, :string
    add_column :profiles, :address, :text
  end
end
