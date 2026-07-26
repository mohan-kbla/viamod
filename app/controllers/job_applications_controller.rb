class JobApplicationsController < ApplicationController
  before_action :set_job_application, only: [:show, :edit, :update, :destroy, :update_status]
  before_action :set_employees, only: [:show, :new, :create, :edit, :update]

  def index
    @q = policy_scope(JobApplication).ransack(params[:q])
    @job_applications = @q.result.includes(assigned_to: :user).order(createdAt: :desc)

    # Compute recruitment stats
    @total_apps = JobApplication.count
    @new_apps = JobApplication.where(status: 'NEW').count
    @shortlisted_apps = JobApplication.where(status: 'SHORTLISTED').count
    @selected_apps = JobApplication.where(status: 'SELECTED').count
    @rejected_apps = JobApplication.where(status: 'REJECTED').count
  end

  def show
    authorize @job_application
  end

  def new
    @job_application = JobApplication.new
    authorize @job_application
  end

  def create
    @job_application = JobApplication.new(job_application_params)
    @job_application.status ||= 'NEW'
    @job_application.hasReference ||= false
    authorize @job_application

    if @job_application.save
      redirect_to job_applications_path, notice: "Job application intake file successfully recorded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @job_application
  end

  def update
    authorize @job_application
    if @job_application.update(job_application_params)
      redirect_to job_application_path(@job_application), notice: "Job application was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @job_application
    @job_application.destroy
    redirect_to job_applications_path, notice: "Job application was successfully deleted."
  end

  def update_status
    authorize @job_application, :update?
    
    # Process updates: status, notes, assignedToId
    update_data = {}
    update_data[:status] = params[:status] if params[:status].present?
    update_data[:notes] = params[:notes] if params[:notes].present?
    update_data[:assignedToId] = params[:assignedToId] if params[:assignedToId].present?

    if @job_application.update(update_data)
      redirect_to job_application_path(@job_application), notice: "Job application status updated successfully."
    else
      redirect_to job_application_path(@job_application), alert: "Failed to update job application status."
    end
  end

  private

  def set_job_application
    @job_application = JobApplication.find(params[:id])
  end

  def set_employees
    @employees = Employee.includes(:user).all
  end

  def job_application_params
    params.require(:job_application).permit(
      :name, :email, :contactNo, :alternateMobile, :fathersName, :dob, :address,
      :highestQualification, :educationBoard, :marksObtained, :certification,
      :appliedFor, :currentCtc, :expectedCtc, :yearsOfExperience, :expectedJoiningDate,
      :experienceType, :experienceDetails, :hasReference, :referenceName, :referenceEmail,
      :referenceContact, :maritalStatus, :panCard, :aadharCard, :status, :assignedToId, :notes, :cvFilePath
    )
  end
end
