class BpoAgent < ApplicationRecord
  self.table_name = 'bpo_agents'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :campaign, class_name: 'BpoCampaign', foreign_key: 'campaignId'

  has_many :call_logs, class_name: 'CallLog', foreign_key: 'agentId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end

BPOAgent = BpoAgent
