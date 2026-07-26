require "test_helper"

class CandidatesControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_cands_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @job_posting = JobPosting.create!(
      title: "Backend Dev",
      description: "Objective",
      department: "Engineering",
      location: "Mumbai",
      type: "Full-Time",
      isActive: true
    )
    
    @candidate = Candidate.create!(
      name: "Ramesh Kumar",
      email: "ramesh_#{suffix}@example.com",
      phone: "+91 9876543210",
      jobPostingId: @job_posting.id,
      stage: "APPLIED",
      rating: 4
    )
  end

  test "should get index" do
    sign_in @admin
    get candidates_url
    assert_response :success
  end

  test "should get new" do
    sign_in @admin
    get new_candidate_url
    assert_response :success
  end

  test "should create candidate profile" do
    sign_in @admin
    assert_difference -> { Candidate.count } => 1 do
      post candidates_url, params: {
        candidate: {
          name: "Suresh Sharma",
          email: "suresh@example.com",
          phone: "+91 9876543211",
          jobPostingId: @job_posting.id,
          stage: "APPLIED",
          rating: 3
        }
      }
    end
    assert_redirected_to candidates_path
  end

  test "should update candidate stage" do
    sign_in @admin
    post update_stage_candidate_url(@candidate, stage: "SHORTLISTED")
    assert_redirected_to candidate_url(@candidate)
    @candidate.reload
    assert_equal "SHORTLISTED", @candidate.stage
  end
end
