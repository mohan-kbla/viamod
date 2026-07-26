class AttendancePolicy < ApplicationPolicy
  def index?
    has_permission?('attendance', 'read')
  end

  def show?
    has_permission?('attendance', 'read', record.employee)
  end

  def create?
    # By default, employees can mark their own attendance
    has_permission?('attendance', 'create', record.employee)
  end

  def update?
    has_permission?('attendance', 'update', record.employee)
  end

  def report?
    has_permission?('attendance', 'read')
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('attendance', 'read')
    end
  end
end
