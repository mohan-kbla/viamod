class ImportClientPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present?
  end

  def create?
    user.present? && (user.role.to_s.upcase == 'SUPER_ADMIN' || user.role.to_s.upcase == 'ADMIN')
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
