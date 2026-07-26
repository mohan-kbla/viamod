class ChatsController < ApplicationController
  before_action :set_chat, only: [:show, :destroy]

  def index
    # Load all chats current user is part of
    @memberships = ChatMember.where(userId: current_user.id).includes(chat: [:chat_messages])
    @chats = @memberships.map(&:chat).compact.sort_by { |c| c.chat_messages.last&.createdAt || c.createdAt }.reverse

    # Load all active users to start DMs
    @users = User.where(status: 'ACTIVE').where.not(id: current_user.id).includes(:employee)

    # Active chat selection
    if params[:id].present?
      @active_chat = Chat.find_by(id: params[:id])
      if @active_chat
        authorize @active_chat, :show?
        @messages = @active_chat.chat_messages.includes(:sender).order(createdAt: :asc)
        
        # Mark as read
        member = @active_chat.chat_members.find_by(userId: current_user.id)
        if member && @messages.any?
          member.update(lastReadMessageId: @messages.last.id)
        end
      else
        @messages = []
      end
    else
      @active_chat = @chats.first
      if @active_chat
        @messages = @active_chat.chat_messages.includes(:sender).order(createdAt: :asc)
      else
        @messages = []
      end
    end

    @new_message = ChatMessage.new
  end

  def create_direct
    target_user_id = params[:userId]
    
    # Check if direct chat already exists
    existing_chats = Chat.where(type: 'DIRECT').joins(:chat_members).where(chat_members: { userId: current_user.id })
    
    direct_chat = nil
    existing_chats.each do |chat|
      members = chat.chat_members.pluck(:userId)
      if members.length == 2 && members.include?(target_user_id)
        direct_chat = chat
        break
      end
    end

    if direct_chat.nil?
      Chat.transaction do
        direct_chat = Chat.create!(
          type: 'DIRECT',
          createdBy: current_user.id
        )
        ChatMember.create!(chatId: direct_chat.id, userId: current_user.id, role: 'ADMIN')
        ChatMember.create!(chatId: direct_chat.id, userId: target_user_id, role: 'ADMIN')
      end
    end

    redirect_to chats_path(id: direct_chat.id)
  end

  def create_group
    name = params[:name]
    user_ids = params[:userIds] || []

    if name.blank?
      redirect_to chats_path, alert: "Group name cannot be blank."
      return
    end

    chat = nil
    Chat.transaction do
      chat = Chat.create!(
        name: name,
        type: 'GROUP',
        createdBy: current_user.id
      )
      
      # Add creator as ADMIN
      ChatMember.create!(chatId: chat.id, userId: current_user.id, role: 'ADMIN')
      
      # Add members
      user_ids.reject(&:blank?).each do |uid|
        next if uid == current_user.id
        ChatMember.create!(chatId: chat.id, userId: uid, role: 'MEMBER')
      end
    end

    redirect_to chats_path(id: chat.id), notice: "Group chat created."
  end

  def create_announcement
    name = params[:name]
    
    unless current_user.role.to_s.upcase == 'SUPER_ADMIN'
      redirect_to chats_path, alert: "Only super admins can create announcement channels."
      return
    end

    if name.blank?
      redirect_to chats_path, alert: "Announcement channel name cannot be blank."
      return
    end

    chat = nil
    Chat.transaction do
      chat = Chat.create!(
        name: name,
        type: 'ANNOUNCEMENT',
        createdBy: current_user.id
      )

      # Add creator as ADMIN
      ChatMember.create!(chatId: chat.id, userId: current_user.id, role: 'ADMIN')

      # Add all active users in the system as MEMBERS
      User.where(status: 'ACTIVE').where.not(id: current_user.id).find_each do |u|
        ChatMember.create!(chatId: chat.id, userId: u.id, role: 'MEMBER')
      end
    end

    redirect_to chats_path(id: chat.id), notice: "Announcement channel created."
  end

  def destroy
    authorize @chat
    Chat.transaction do
      @chat.chat_members.destroy_all
      @chat.chat_messages.destroy_all
      @chat.destroy
    end
    redirect_to chats_path, notice: "Chat room deleted successfully."
  end

  private

  def set_chat
    @chat = Chat.find(params[:id])
  end
end
