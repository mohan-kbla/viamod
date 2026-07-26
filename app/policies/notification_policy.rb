class NotificationPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present? && record.userId == user.id
  end

  def update?
    show?
  end

  def destroy?
    show?
  end

  class Scope < Scope
    def resolve
      scope.where(userId: user.id)
    end
  end
end
