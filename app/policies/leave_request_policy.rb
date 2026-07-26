class LeaveRequestPolicy < ApplicationPolicy
  def index?
    has_permission?('leaves', 'read')
  end

  def show?
    has_permission?('leaves', 'read', record.employee)
  end

  def create?
    has_permission?('leaves', 'create', record.employee)
  end

  def update?
    has_permission?('leaves', 'create', record.employee) || has_permission?('leaves', 'approve', record.employee)
  end

  def approve?
    has_permission?('leaves', 'approve', record.employee)
  end

  def reject?
    approve?
  end

  def review?
    has_permission?('leaves', 'approve')
  end

  def cancel?
    record.employeeId == user.employee&.id
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('leaves', 'read')
    end
  end
end
