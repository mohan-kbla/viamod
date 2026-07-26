class TaskPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    return true if user.role.to_s.upcase == 'SUPER_ADMIN'
    
    emp = user.employee
    return false unless emp

    record.assigneeId == emp.id || 
      record.reporterId == emp.id || 
      record.tagged_employees.include?(emp)
  end

  def create?
    user.employee.present?
  end

  def update?
    return true if user.role.to_s.upcase == 'SUPER_ADMIN'

    emp = user.employee
    return false unless emp

    record.assigneeId == emp.id || 
      record.reporterId == emp.id || 
      (record.assignee && record.assignee.managerId == emp.id) ||
      (record.reporter && record.reporter.managerId == emp.id)
  end

  def destroy?
    user.role.to_s.upcase == 'SUPER_ADMIN'
  end

  class Scope < Scope
    def resolve
      return scope.all if user.role.to_s.upcase == 'SUPER_ADMIN'

      emp = user.employee
      return scope.none unless emp

      # Standard employees only see tasks assigned, reported, or tagged to them
      scope.joins("LEFT JOIN _tasktaggedemployees ON _tasktaggedemployees.B = tasks.id")
           .where("tasks.assigneeId = ? OR tasks.reporterId = ? OR _tasktaggedemployees.A = ?", emp.id, emp.id, emp.id)
           .distinct
    end
  end
end
