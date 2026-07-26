class BranchPolicy < ApplicationPolicy
  def index?
    has_permission?('branches', 'read')
  end

  def show?
    has_permission?('branches', 'read')
  end

  def create?
    has_permission?('branches', 'create')
  end

  def update?
    has_permission?('branches', 'update')
  end

  def destroy?
    has_permission?('branches', 'delete')
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('branches', 'read')
    end
  end
end
