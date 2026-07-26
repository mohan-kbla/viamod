class Candidate < ApplicationRecord
  self.table_name = 'candidates'
  self.primary_key = 'id'

  before_create :generate_uuid

  belongs_to :job_posting, class_name: 'JobPosting', foreign_key: 'jobPostingId'

  def self.ransackable_attributes(auth_object = nil)
    ["name", "email", "phone", "stage", "rating", "createdAt", "jobPostingId"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["job_posting"]
  end

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
