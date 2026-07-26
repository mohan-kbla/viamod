require "test_helper"

class PerformanceReviewsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_reviews_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    @employee_user = User.create!(
      email: "employee_reviews_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-REV-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @review = PerformanceReview.create!(
      employeeId: @employee.id,
      reviewerId: @admin.id,
      rating: 4.5,
      period: "Q1-2026",
      strengths: "Good code quality",
      improvements: "Speed up delivery",
      comments: "Decent Q1 results",
      status: "COMPLETED",
      completedAt: Time.now
    )
  end

  test "should get index" do
    sign_in @admin
    get performance_reviews_url
    assert_response :success
  end

  test "should get new" do
    sign_in @admin
    get new_performance_review_url
    assert_response :success
  end

  test "should create performance review" do
    sign_in @admin
    assert_difference -> { PerformanceReview.count } => 1 do
      post performance_reviews_url, params: {
        performance_review: {
          employeeId: @employee.id,
          rating: 5.0,
          period: "Q2-2026",
          strengths: "Excellent",
          improvements: "None",
          comments: "Perfect job"
        }
      }
    end
    assert_redirected_to performance_reviews_path
  end
end
