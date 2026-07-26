class PayrollPolicy < ApplicationPolicy
  def show?
    has_permission?('payroll', 'read', record.employee)
  end

  def create?
    has_permission?('payroll', 'create')
  end

  def update?
    has_permission?('payroll', 'update')
  end

  class Scope < Scope
    def resolve
      filter_by_permission_scope('payroll', 'read')
    end
  end
end
