class AiInsight < ApplicationRecord
  self.table_name = 'ai_insights'
  self.primary_key = 'id'

  before_create :generate_uuid


  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end

AIInsight = AiInsight
