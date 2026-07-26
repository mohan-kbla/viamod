class PerformanceReviewPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)
    
    emp = user.employee
    record.reviewerId == user.id || 
      (emp && record.employeeId == emp.id) ||
      (emp && record.employee&.managerId == emp.id)
  end

  def create?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)
    
    # Or direct manager
    emp = user.employee
    emp.present? && Employee.exists?(managerId: emp.id)
  end

  def update?
    create?
  end

  class Scope < Scope
    def resolve
      return scope.all if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)

      emp = user.employee
      return scope.none unless emp

      scope.joins(:employee)
           .where("performance_reviews.reviewerId = ? OR performance_reviews.employeeId = ? OR employees.managerId = ?", user.id, emp.id, emp.id)
    end
  end
end
