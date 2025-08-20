class MakeDesignationIdNullableInProfile < ActiveRecord::Migration[8.0]
  def change
    change_column_null :profiles, :designation_id, true
    change_column_null :profiles, :department_id, true
  end
end
