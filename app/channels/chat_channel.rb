class ChatChannel < ApplicationCable::Channel
  def subscribed
    stream_from "chat_room_#{params[:chat_id]}"
  end

  def unsubscribed
  end
end
