require "test_helper"

class ChatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    suffix = SecureRandom.hex(3)
    @user1 = User.create!(
      email: "user1_chat_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Sender',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    @user2 = User.create!(
      email: "user2_chat_#{suffix}@viamod.com",
      password: 'password123',
      firstName: 'Receiver',
      lastName: 'User',
      role: 'EMPLOYEE',
      status: 'ACTIVE'
    )
    
    # Pre-create a direct chat room
    @chat = Chat.create!(type: 'DIRECT', createdBy: @user1.id)
    ChatMember.create!(chatId: @chat.id, userId: @user1.id, role: 'ADMIN')
    ChatMember.create!(chatId: @chat.id, userId: @user2.id, role: 'ADMIN')
  end

  test "should get index when logged in" do
    sign_in @user1
    get chats_url
    assert_response :success
  end

  test "should create direct chat and redirect" do
    sign_in @user1
    # Triggering direct chat creation with user2
    assert_no_difference -> { Chat.count } do
      post create_direct_chats_url, params: { userId: @user2.id }
    end
    assert_redirected_to chats_url(id: @chat.id)
  end

  test "should create new group chat" do
    sign_in @user1
    assert_difference -> { Chat.count } => 1 do
      post create_group_chats_url, params: { name: "Project Delivery", userIds: [@user2.id] }
    end
    assert_redirected_to chats_url(id: Chat.find_by(name: "Project Delivery").id)
  end

  test "should send message inside chat room" do
    sign_in @user1
    assert_difference -> { ChatMessage.count } => 1 do
      post chat_chat_messages_url(@chat), params: {
        chat_message: {
          content: "Hello recipient!"
        }
      }
    end
    assert_redirected_to chats_url(id: @chat.id)
  end
end
