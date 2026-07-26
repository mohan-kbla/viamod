class JobPostingPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present?
  end

  def create?
    user.present? && ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)
  end

  def update?
    create?
  end

  def destroy?
    create?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
