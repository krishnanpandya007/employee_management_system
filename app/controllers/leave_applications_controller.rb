class LeaveApplicationsController < ApplicationController
  before_action :set_leave_application, only: %i[ show edit update destroy ]

  # GET /leave_applications or /leave_applications.json
  def index
    @leave_applications = LeaveApplication.all
  end

  # GET /leave_applications/1 or /leave_applications/1.json
  def show
  end

  # GET /leave_applications/new
  def new
    @leave_application = LeaveApplication.new
  end

  # GET /leave_applications/1/edit
  def edit
  end

  # POST /leave_applications or /leave_applications.json
  def create
    @leave_application = LeaveApplication.new(**leave_application_params, user_id: current_user.id)

    respond_to do |format|
      if @leave_application.save
        format.html { redirect_to @leave_application, notice: "Leave application was successfully created." }
        format.json { render :show, status: :created, location: @leave_application }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @leave_application.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /leave_applications/1 or /leave_applications/1.json
  def update
    respond_to do |format|
      if @leave_application.update(leave_application_params)
        format.html { redirect_to @leave_application, notice: "Leave application was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @leave_application }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @leave_application.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /leave_applications/1 or /leave_applications/1.json
  def destroy
    @leave_application.destroy!

    respond_to do |format|
      format.html { redirect_to leave_applications_path, notice: "Leave application was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_leave_application
      @leave_application = LeaveApplication.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def leave_application_params
      params.require(:leave_application).permit(:category, :description)
    end
end
