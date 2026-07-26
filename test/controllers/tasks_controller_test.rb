require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_tasks_#{suffix}@viamod.com",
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
      email: "employee_tasks_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-TSK-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Tester',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @task = Task.create!(
      title: "Test Task",
      description: "Description",
      status: "To Do",
      priority: "MEDIUM",
      type: "TASK",
      reporterId: @employee.id
    )
  end

  test "should get index when logged in" do
    sign_in @employee_user
    get tasks_url
    assert_response :success
  end

  test "should get show when logged in" do
    sign_in @employee_user
    get task_url(@task)
    assert_response :success
  end

  test "should create task when logged in" do
    sign_in @employee_user
    assert_difference -> { Task.count } => 1, -> { TaskHistory.count } => 2 do
      post tasks_url, params: {
        task: {
          title: "New Task Title",
          description: "New description",
          priority: "HIGH",
          status: "To Do",
          type: "TASK",
          assigneeId: @employee.id
        }
      }
    end
    assert_redirected_to task_url(Task.find_by(title: "New Task Title"))
  end

  test "should update status and record history log" do
    sign_in @employee_user
    assert_difference -> { TaskHistory.count } => 1 do
      post update_status_task_url(@task, status: "In Progress")
    end
    assert_redirected_to task_url(@task)
    @task.reload
    assert_equal "In Progress", @task.status
  end
end
