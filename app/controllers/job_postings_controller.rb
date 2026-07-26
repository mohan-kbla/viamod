class JobPostingsController < ApplicationController
  before_action :set_job_posting, only: [:show, :edit, :update, :destroy]

  def index
    @q = policy_scope(JobPosting).ransack(params[:q])
    @job_postings = @q.result.order(createdAt: :desc)

    # Compute recruitment stats
    @total_jobs = JobPosting.where(isActive: true).count
    @total_candidates = Candidate.count
    @hired_count = Candidate.where(stage: 'HIRED').count
    @pending_count = Candidate.where(stage: 'APPLIED').count
  end

  def show
    authorize @job_posting
    @candidates = @job_posting.candidates.order(createdAt: :desc)
  end

  def new
    @job_posting = JobPosting.new
    authorize @job_posting
  end

  def create
    @job_posting = JobPosting.new(job_posting_params)
    @job_posting.isActive = true if @job_posting.isActive.nil?
    authorize @job_posting

    if @job_posting.save
      redirect_to job_postings_path, notice: "Job posting was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @job_posting
  end

  def update
    authorize @job_posting
    if @job_posting.update(job_posting_params)
      redirect_to job_posting_path(@job_posting), notice: "Job posting was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @job_posting
    @job_posting.destroy
    redirect_to job_postings_path, notice: "Job posting was successfully deleted."
  end

  private

  def set_job_posting
    @job_posting = JobPosting.find(params[:id])
  end

  def job_posting_params
    params.require(:job_posting).permit(:title, :description, :department, :location, :type, :salaryRange, :closingDate, :isActive)
  end
end
