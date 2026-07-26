require "test_helper"

class JobPostingsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_jobs_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @job_posting = JobPosting.create!(
      title: "Senior Rails Dev",
      description: "Complete description",
      department: "Engineering",
      location: "Mumbai",
      type: "Full-Time",
      salaryRange: "₹15,00,000",
      closingDate: 30.days.from_now,
      isActive: true
    )
  end

  test "should get index when logged in" do
    sign_in @admin
    get job_postings_url
    assert_response :success
  end

  test "should get new when logged in" do
    sign_in @admin
    get new_job_posting_url
    assert_response :success
  end

  test "should create job posting" do
    sign_in @admin
    assert_difference -> { JobPosting.count } => 1 do
      post job_postings_url, params: {
        job_posting: {
          title: "Intake Agent",
          description: "Details",
          department: "BPO",
          location: "Delhi",
          type: "Full-Time"
        }
      }
    end
    assert_redirected_to job_postings_path
  end

  test "should show job posting details" do
    sign_in @admin
    get job_posting_url(@job_posting)
    assert_response :success
  end
end
