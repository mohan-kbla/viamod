class JobPosting < ApplicationRecord
  self.table_name = 'job_postings'
  self.primary_key = 'id'

  before_create :generate_uuid


  has_many :candidates, class_name: 'Candidate', foreign_key: 'jobPostingId', dependent: :destroy

  def self.ransackable_attributes(auth_object = nil)
    ["title", "department", "location", "type", "isActive", "createdAt"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["candidates"]
  end

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
