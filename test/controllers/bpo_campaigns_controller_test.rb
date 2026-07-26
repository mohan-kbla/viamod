require "test_helper"

class BpoCampaignsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_bpo_#{suffix}@viamod.com",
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
      email: "agent_bpo_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Agent',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @employee = Employee.create!(
      employeeId: "VIA-BPO-#{suffix}",
      userId: @employee_user.id,
      departmentId: @dept.id,
      branchId: @branch.id,
      designation: 'Support Specialist',
      salary: 10000.0,
      dateOfJoining: '2026-04-01',
      employmentType: 'FULL_TIME'
    )
    
    @campaign = BpoCampaign.create!(
      name: "Inbound Support #{suffix}",
      client: "Client #{suffix}",
      slaTarget: 24.0,
      startDate: Time.now,
      isActive: true
    )
  end

  test "should get campaign index" do
    sign_in @admin
    get bpo_campaigns_url
    assert_response :success
  end

  test "should create BPO campaign" do
    sign_in @admin
    suffix2 = SecureRandom.hex(3)
    assert_difference -> { BpoCampaign.count } => 1 do
      post bpo_campaigns_url, params: {
        bpo_campaign: {
          name: "Campaign New #{suffix2}",
          client: "Global Client",
          slaTarget: "12.5",
          startDate: Time.now.to_s,
          isActive: "1"
        }
      }
    end
    assert_redirected_to bpo_campaigns_path
  end

  test "should assign call agent" do
    sign_in @admin
    assert_difference -> { BpoAgent.count } => 1 do
      post bpo_campaign_bpo_agents_url(@campaign), params: {
        employeeId: @employee.id,
        qualityScore: "8.5"
      }
    end
    assert_redirected_to bpo_campaign_path(@campaign)
  end

  test "should register support ticket" do
    sign_in @admin
    assert_difference -> { Ticket.count } => 1 do
      post bpo_campaign_tickets_url(@campaign), params: {
        ticket: {
          subject: "SLA Delay",
          description: "Delay response on delivery",
          priority: "HIGH",
          category: "General"
        }
      }
    end
    assert_redirected_to bpo_campaign_path(@campaign)
  end
end
