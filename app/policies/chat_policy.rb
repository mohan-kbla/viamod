class ChatPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present? && record.chat_members.exists?(userId: user.id)
  end

  def create?
    user.present?
  end

  def create_direct?
    user.present?
  end

  def create_group?
    user.present?
  end

  def create_announcement?
    user.present? && user.role.to_s.upcase == 'SUPER_ADMIN'
  end

  def destroy?
    return true if user.role.to_s.upcase == 'SUPER_ADMIN'
    
    # Or if they are admin member of the chat
    member = record.chat_members.find_by(userId: user.id)
    member.present? && member.role.to_s.upcase == 'ADMIN'
  end

  class Scope < Scope
    def resolve
      return scope.all if user.role.to_s.upcase == 'SUPER_ADMIN'

      scope.joins(:chat_members).where(chat_members: { userId: user.id })
    end
  end
end
