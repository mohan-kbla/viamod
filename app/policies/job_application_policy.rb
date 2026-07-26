class JobApplicationPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    return true if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)
    
    # Or if assigned interviewer
    emp = user.employee
    emp.present? && record.assignedToId == emp.id
  end

  def create?
    user.present?
  end

  def update?
    show?
  end

  def destroy?
    user.present? && ['SUPER_ADMIN', 'ADMIN'].include?(user.role.to_s.upcase)
  end

  class Scope < Scope
    def resolve
      return scope.all if ['SUPER_ADMIN', 'ADMIN', 'HR_MANAGER'].include?(user.role.to_s.upcase)

      emp = user.employee
      return scope.none unless emp

      # Interviewers only see applications assigned to them
      scope.where(assignedToId: emp.id)
    end
  end
end
