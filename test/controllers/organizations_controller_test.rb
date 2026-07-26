require "test_helper"

class OrganizationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = User.create!(
      email: 'admin_test_org@viamod.com',
      password: 'password123',
      firstName: 'Admin',
      lastName: 'Test',
      role: 'SUPER_ADMIN'
    )
    
    @org = Organization.first || Organization.create!(name: "Test Org Main", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    
    sign_in @admin
  end

  test "should get show" do
    get organization_url(@org)
    assert_response :success
  end

  test "should get edit" do
    get edit_organization_url(@org)
    assert_response :success
  end
end
