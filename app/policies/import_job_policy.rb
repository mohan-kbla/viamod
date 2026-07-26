class ImportJobPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present?
  end

  def create?
    user.present?
  end

  def destroy?
    user.present? && (user.role.to_s.upcase == 'SUPER_ADMIN' || user.role.to_s.upcase == 'ADMIN')
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
