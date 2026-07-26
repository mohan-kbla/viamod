class BpoCampaign < ApplicationRecord
  self.table_name = 'bpo_campaigns'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :bpo_agents, class_name: 'BpoAgent', foreign_key: 'campaignId', dependent: :destroy
  has_many :call_logs, class_name: 'CallLog', foreign_key: 'campaignId', dependent: :destroy
  has_many :tickets, class_name: 'Ticket', foreign_key: 'campaignId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end

BPOCampaign = BpoCampaign
