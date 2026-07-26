class JobApplication < ApplicationRecord
  self.table_name = 'job_applications'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :assigned_to, class_name: 'Employee', foreign_key: 'assignedToId', optional: true

  def self.ransackable_attributes(auth_object = nil)
    ["name", "email", "appliedFor", "status", "createdAt"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["assigned_to"]
  end

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
