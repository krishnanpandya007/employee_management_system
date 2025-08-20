class AddDefaultStatusInLeaveApplications < ActiveRecord::Migration[8.0]
  def change
    change_column_default :leave_applications, :status, from: nil, to: "Pending"
  end
end
