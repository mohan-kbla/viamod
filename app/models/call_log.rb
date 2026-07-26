class CallLog < ApplicationRecord
  self.table_name = 'call_logs'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :agent, class_name: 'BPOAgent', foreign_key: 'agentId'
  belongs_to :campaign, class_name: 'BPOCampaign', foreign_key: 'campaignId'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
