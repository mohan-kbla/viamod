require "test_helper"

class QuarterlyGoalsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    @dept = Department.create!(name: "Test Dept #{suffix}", code: "TDE-#{suffix}", organizationId: @org.id)
    
    @employee_user = User.create!(
      email: "employee_goals_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-GOL-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @goal = QuarterlyGoal.create!(
      employeeId: @employee.id,
      title: "Complete Rails Rebuild",
      description: "Objective target",
      period: "Q2-2026",
      status: "DRAFT"
    )
  end

  test "should get index" do
    sign_in @employee_user
    get quarterly_goals_url
    assert_response :success
  end

  test "should create draft quarterly goal" do
    sign_in @employee_user
    assert_difference -> { QuarterlyGoal.count } => 1 do
      post quarterly_goals_url, params: {
        quarterly_goal: {
          title: "New Target Q3",
          description: "Goal details",
          period: "Q3-2026"
        }
      }
    end
    assert_redirected_to quarterly_goals_path
  end

  test "should submit goal achievements for review" do
    sign_in @employee_user
    post submit_review_quarterly_goal_url(@goal), params: {
      quarterly_goal: {
        achievementStatus: "ACHIEVED",
        employeeComment: "Done everything perfectly"
      }
    }
    assert_redirected_to quarterly_goals_path
    @goal.reload
    assert_equal "SUBMITTED_FOR_REVIEW", @goal.status
  end
end
