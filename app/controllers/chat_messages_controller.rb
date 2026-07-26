class ChatMessagesController < ApplicationController
  before_action :set_chat

  def create
    member = @chat.chat_members.find_by(userId: current_user.id)
    if member.nil?
      render json: { error: "Not a member of this chat" }, status: :forbidden
      return
    end

    if @chat.type == 'ANNOUNCEMENT' && member.role != 'ADMIN'
      render json: { error: "Only admins can message in announcement channels" }, status: :forbidden
      return
    end

    @message = @chat.chat_messages.build(message_params)
    @message.senderId = current_user.id
    @message.type = 'TEXT'

    if @message.save
      respond_to do |format|
        format.html { redirect_to chats_path(id: @chat.id) }
        format.json { render json: @message, status: :created }
      end
    else
      respond_to do |format|
        format.html { redirect_to chats_path(id: @chat.id), alert: "Message could not be sent." }
        format.json { render json: @message.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  def set_chat
    @chat = Chat.find(params[:chat_id])
  end

  def message_params
    params.require(:chat_message).permit(:content, :replyToId)
  end
end
