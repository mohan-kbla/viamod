class CandidatesController < ApplicationController
  before_action :set_candidate, only: [:show, :edit, :update, :destroy, :update_stage]
  before_action :set_job_postings, only: [:new, :create, :edit, :update]

  def index
    @q = policy_scope(Candidate).ransack(params[:q])
    @candidates = @q.result.includes(:job_posting).order(createdAt: :desc)
    
    # Filter options
    @job_postings_filter = JobPosting.order(:title)
  end

  def show
    authorize @candidate
  end

  def new
    @candidate = Candidate.new
    authorize @candidate
  end

  def create
    @candidate = Candidate.new(candidate_params)
    @candidate.stage ||= 'APPLIED'
    authorize @candidate

    if @candidate.save
      redirect_to candidates_path, notice: "Candidate was successfully recorded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @candidate
  end

  def update
    authorize @candidate
    if @candidate.update(candidate_params)
      redirect_to candidate_path(@candidate), notice: "Candidate profile was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @candidate
    @candidate.destroy
    redirect_to candidates_path, notice: "Candidate was successfully deleted."
  end

  def update_stage
    authorize @candidate, :update?
    new_stage = params[:stage]

    if @candidate.update(stage: new_stage)
      redirect_to candidate_path(@candidate), notice: "Candidate stage updated to #{new_stage.humanize}."
    else
      redirect_to candidate_path(@candidate), alert: "Failed to update candidate stage."
    end
  end

  private

  def set_candidate
    @candidate = Candidate.find(params[:id])
  end

  def set_job_postings
    @job_postings = JobPosting.where(isActive: true).order(:title)
  end

  def candidate_params
    params.require(:candidate).permit(:name, :email, :phone, :jobPostingId, :stage, :rating, :interviewDate, :notes, :resumeUrl, :aiScore)
  end
end
