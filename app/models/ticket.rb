class Ticket < ApplicationRecord
  self.table_name = 'tickets'
  self.primary_key = 'id'

  before_create :generate_uuid
  before_create :generate_ticket_fields

  belongs_to :campaign, class_name: 'BpoCampaign', foreign_key: 'campaignId', optional: true

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end

  def generate_ticket_fields
    self.ticketId = "TIC-#{SecureRandom.hex(4).upcase}" if ticketId.blank?
    self.category = "General" if category.blank?
  end
end
