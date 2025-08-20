# app/controllers/profile_controller.rb
class PageController < ApplicationController
  def dashboard
    # Rails.logger.info current_user.profile
    if current_user.present? && current_user.profile.present?
      request.variant = current_user.profile.designation.name.downcase.to_sym

      @employees = Profile.order(created_at: :desc).limit(5)

      # Salaries (latest)
      Rails.logger.error request.variant
      if request.variant == [ :employee ]
        @salaries = Salary.where(user_id: current_user.id).order(created_at: :desc)
        @leave_requests = LeaveApplication.where(user_id: current_user.id)
                                        .order(created_at: :desc)
      else
        @salaries = Salary.includes(:user).order(created_at: :desc).limit(5)
        @leave_requests = LeaveApplication.includes(:user)
                                        .where(status: "Pending")
                                        .order(created_at: :desc)
                                        .limit(5)
      end


    end

    render :dashboard
  end
end
