class Asset < ApplicationRecord
  self.table_name = 'assets'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :asset_assignments, class_name: 'AssetAssignment', foreign_key: 'assetId', dependent: :destroy

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
