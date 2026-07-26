class EmployeePolicy < ApplicationPolicy
  def index?
    has_permission?('employees', 'read')
  end

  def show?
    has_permission?('employees', 'read', record)
  end

  def create?
    has_permission?('employees', 'create')
  end

  def update?
    has_permission?('employees', 'update', record)
  end

  def destroy?
    has_permission?('employees', 'delete', record)
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('employees', 'read')
    end
  end
end
