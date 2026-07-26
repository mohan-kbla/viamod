class User < ApplicationRecord
  include Authorizable

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :recoverable, :validatable

  # Virtual attribute for authenticating by email or employee ID
  attr_accessor :login

  # Override Devise login resolver
  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    if (login = conditions.delete(:login))
      # Check by email first
      user = find_by(email: login.strip.downcase)
      return user if user

      # Otherwise check by associated employeeId
      joins(:employee).find_by(employees: { employeeId: login.strip })
    elsif conditions.has_key?(:email)
      find_by(email: conditions[:email].strip.downcase)
    end
  end

  self.table_name = 'users'
  self.primary_key = 'id'

  # Alias Devise attributes to match existing MySQL schema column casing
  alias_attribute :encrypted_password, :password
  alias_attribute :reset_password_token, :resetPasswordToken
  alias_attribute :reset_password_sent_at, :resetPasswordExpires

  before_create :generate_uuid

  def self.ransackable_attributes(auth_object = nil)
    ["firstName", "lastName", "email"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["employee"]
  end

  belongs_to :custom_role, class_name: 'CustomRole', foreign_key: 'customRoleId', optional: true

  has_many :audit_logs, class_name: 'AuditLog', foreign_key: 'userId', dependent: :destroy
  has_many :chat_members, class_name: 'ChatMember', foreign_key: 'userId', dependent: :destroy
  has_many :chat_messages, class_name: 'ChatMessage', foreign_key: 'senderId', dependent: :destroy
  has_many :message_reactions, class_name: 'MessageReaction', foreign_key: 'userId', dependent: :destroy
  has_many :notifications, class_name: 'Notification', foreign_key: 'userId', dependent: :destroy
  has_many :task_comments, class_name: 'TaskComment', foreign_key: 'userId', dependent: :destroy
  has_many :task_histories, class_name: 'TaskHistory', foreign_key: 'userId', dependent: :destroy
  has_many :user_permission_overrides, class_name: 'UserPermissionOverride', foreign_key: 'userId', dependent: :destroy
  has_one :employee, class_name: 'Employee', foreign_key: 'userId', dependent: :destroy

  # Roles enum
  enum :role, {
    super_admin: 'SUPER_ADMIN',
    admin: 'ADMIN',
    hr_manager: 'HR_MANAGER',
    hr_executive: 'HR_EXECUTIVE',
    bpo_manager: 'BPO_MANAGER',
    bpo_agent: 'BPO_AGENT',
    team_lead: 'TEAM_LEAD',
    employee: 'EMPLOYEE',
    field_executive: 'FIELD_EXECUTIVE',
    finance_manager: 'FINANCE_MANAGER',
    recruiter: 'RECRUITER'
  }, default: 'EMPLOYEE'

  # Status enum
  enum :status, {
    active: 'ACTIVE',
    inactive: 'INACTIVE',
    suspended: 'SUSPENDED',
    pending: 'PENDING'
  }, default: 'ACTIVE'

  def full_name
    "#{firstName} #{lastName}".strip
  end

  private

  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
