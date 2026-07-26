class DepartmentPolicy < ApplicationPolicy
  def index?
    has_permission?('departments', 'read')
  end

  def show?
    has_permission?('departments', 'read')
  end

  def create?
    has_permission?('departments', 'create')
  end

  def update?
    has_permission?('departments', 'update')
  end

  def destroy?
    has_permission?('departments', 'delete')
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('departments', 'read')
    end
  end
end
