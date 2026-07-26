require "test_helper"

class ImportJobsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_import_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @import_client = ImportClient.create!(
      code: "IMP-#{suffix}",
      name: "Import Corp",
      description: "Excel intake test"
    )

    @schema = ImportSchema.create!(
      clientId: @import_client.id,
      name: "Roster Schema",
      description: "Employee Roster mapping",
      detectedHeaders: ["Employee Email", "Emp Name"],
      mappings: {
        "Employee Email" => { canonicalName: "email", dataType: "email", required: true, validationRules: [] },
        "Emp Name" => { canonicalName: "name", dataType: "string", required: false, validationRules: [] }
      }
    )

    @job = ImportJob.create!(
      clientId: @import_client.id,
      schemaId: @schema.id,
      fileName: "test.xlsx",
      originalName: "test.xlsx",
      fileSize: 1024,
      sheetName: "Sheet1",
      status: "PENDING",
      totalRows: 1,
      detectedHeaders: ["Employee Email", "Emp Name"],
      createdBy: @admin.id
    )

    @record = ImportRecord.create!(
      clientId: @import_client.id,
      jobId: @job.id,
      rowIndex: 2,
      data: { email: "invalid-email-format", name: "Ramesh" },
      rawData: { "Employee Email" => "invalid-email-format", "Emp Name" => "Ramesh" },
      status: "INVALID",
      errors: ["Row 2: 'Employee Email' must be a valid email, got 'invalid-email-format'"]
    )
  end

  test "should get import clients list" do
    sign_in @admin
    get import_clients_url
    assert_response :success
  end

  test "should create import client" do
    sign_in @admin
    suffix2 = SecureRandom.hex(3)
    assert_difference -> { ImportClient.count } => 1 do
      post import_clients_url, params: {
        import_client: {
          code: "IMP-NEW-#{suffix2}",
          name: "Global Import",
          description: "Spreadsheet sync"
        }
      }
    end
    assert_redirected_to import_client_path(ImportClient.find_by(code: "IMP-NEW-#{suffix2}"))
  end

  test "should define schema mappings" do
    sign_in @admin
    assert_difference -> { ImportSchema.count } => 1 do
      post import_client_import_schemas_url(@import_client), params: {
        import_schema: {
          name: "Salary Schema",
          description: "Monthly salary details"
        },
        headers: ["Emp Code", "Gross Pay"],
        canonicals: ["employeeId", "grossPay"],
        types: ["string", "number"],
        requireds: ["1", "0"]
      }
    end
    assert_redirected_to import_client_path(@import_client)
  end

  test "should show import job details" do
    sign_in @admin
    get import_job_url(@job)
    assert_response :success
  end

  test "should correct record inline" do
    sign_in @admin
    patch import_record_url(@record), params: {
      data: {
        email: "ramesh@example.com"
      }
    }
    assert_redirected_to import_job_path(@job)
    @record.reload
    assert_equal "VALID", @record.status
    assert_nil @record.record_errors
  end
end
