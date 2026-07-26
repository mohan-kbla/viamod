require "test_helper"

class ClientsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @admin = User.create!(
      email: "admin_client_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Admin',
      lastName: 'User',
      role: 'SUPER_ADMIN',
      status: 'ACTIVE'
    )
    
    @org = Organization.create!(name: "Test Org #{suffix}", industry: "Tech", website: "https://test.com", city: "Mumbai", state: "MH", country: "India")
    @branch = Branch.create!(name: "Test Branch #{suffix}", code: "TBR-#{suffix}", city: "Mumbai", state: "MH", organizationId: @org.id)
    
    @client = Client.create!(
      code: "CLI-#{suffix}",
      name: "Acme Corp",
      industry: "Software",
      status: "ACTIVE",
      branchId: @branch.id,
      city: "Mumbai",
      manager: "Rajiv Shah",
      currency: "INR"
    )
  end

  test "should get index" do
    sign_in @admin
    get clients_url
    assert_response :success
  end

  test "should get new" do
    sign_in @admin
    get new_client_url
    assert_response :success
  end

  test "should create client with contacts" do
    sign_in @admin
    suffix2 = SecureRandom.hex(3)
    assert_difference -> { Client.count } => 1 do
      post clients_url, params: {
        client: {
          code: "CLI-NEW-#{suffix2}",
          name: "Global Tech",
          industry: "BPO",
          status: "ACTIVE",
          branchId: @branch.id,
          city: "Mumbai",
          manager: "Rajiv Shah",
          currency: "INR"
        },
        contacts: [
          { name: "John Contact", email: "john@global.com", designation: "Director", isPrimary: "true" }
        ]
      }
    end
    assert_redirected_to client_path(Client.find_by(code: "CLI-NEW-#{suffix2}"))
  end

  test "should update client" do
    sign_in @admin
    patch client_url(@client), params: {
      client: {
        name: "Acme Corp Renewed"
      }
    }
    assert_redirected_to client_path(@client)
    @client.reload
    assert_equal "Acme Corp Renewed", @client.name
  end
end
