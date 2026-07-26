require "test_helper"

class JobApplicationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_apps_#{suffix}@viamod.com",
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
      email: "employee_apps_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Employee',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-APP-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Interviewer',
      salary: 15000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @job_application = JobApplication.create!(
      name: "John Doe",
      email: "john_doe_#{suffix}@example.com",
      contactNo: "+91 9876543210",
      fathersName: "Richard Doe",
      dob: "1995-05-15",
      address: "Mumbai, MH",
      highestQualification: "B.Tech CS",
      appliedFor: "Ruby Developer",
      status: "NEW"
    )
  end

  test "should get index" do
    sign_in @admin
    get job_applications_url
    assert_response :success
  end

  test "should create job application intake" do
    sign_in @admin
    assert_difference -> { JobApplication.count } => 1 do
      post job_applications_url, params: {
        job_application: {
          name: "Alice Smith",
          email: "alice@example.com",
          contactNo: "+91 9876543211",
          fathersName: "Bob Smith",
          dob: "1996-06-20",
          address: "Delhi, DL",
          highestQualification: "MBA",
          appliedFor: "HR Executive",
          status: "NEW"
        }
      }
    end
    assert_redirected_to job_applications_path
  end

  test "should show job application details" do
    sign_in @admin
    get job_application_url(@job_application)
    assert_response :success
  end

  test "should update status and assign interviewer" do
    sign_in @admin
    post update_status_job_application_url(@job_application), params: {
      status: "SHORTLISTED",
      assignedToId: @employee.id,
      notes: "Clear screening round"
    }
    assert_redirected_to job_application_url(@job_application)
    @job_application.reload
    assert_equal "SHORTLISTED", @job_application.status
    assert_equal @employee.id, @job_application.assignedToId
    assert_equal "Clear screening round", @job_application.notes
  end
end
