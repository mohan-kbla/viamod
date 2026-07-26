class AppearanceChannel < ApplicationCable::Channel
  def subscribed
    stream_from "appearance_channel"
    current_user.update(presenceStatus: 'ONLINE')
    ActionCable.server.broadcast("appearance_channel", { user_id: current_user.id, status: 'ONLINE' })
  end

  def unsubscribed
    current_user.update(presenceStatus: 'OFFLINE', lastSeen: Time.now)
    ActionCable.server.broadcast("appearance_channel", { user_id: current_user.id, status: 'OFFLINE', last_seen: Time.now.strftime('%b %d, %I:%M %p') })
  end
end
