class QuarterlyGoalPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)

    emp = user.employee
    return false unless emp

    record.employeeId == emp.id || record.employee&.managerId == emp.id
  end

  def create?
    user.employee.present?
  end

  def update?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)

    emp = user.employee
    return false unless emp

    # Owner can update draft or comments, direct manager can review
    record.employeeId == emp.id || record.employee&.managerId == emp.id
  end

  def submit_review?
    emp = user.employee
    emp.present? && record.employeeId == emp.id
  end

  def review?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)
    
    emp = user.employee
    emp.present? && record.employee&.managerId == emp.id
  end

  class Scope < Scope
    def resolve
      return scope.all if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)

      emp = user.employee
      return scope.none unless emp

      scope.joins(:employee)
           .where("quarterly_goals.employeeId = ? OR employees.managerId = ?", emp.id, emp.id)
    end
  end
end
