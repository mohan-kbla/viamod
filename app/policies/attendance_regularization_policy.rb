class AttendanceRegularizationPolicy < ApplicationPolicy
  def index?
    has_permission?('attendance', 'read')
  end

  def create?
    # Any logged in employee can apply for regularization
    user.employee.present?
  end

  def new?
    create?
  end

  def update?
    # Only admins or roles with attendance update permissions can approve/reject regularization
    has_permission?('attendance', 'update')
  end
end
