# frozen_string_literal: true

class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  def create?
    false
  end

  def new?
    create?
  end

  def update?
    false
  end

  def edit?
    update?
  end

  def destroy?
    false
  end

  protected

  def has_permission?(module_name, action, target_employee = nil)
    user&.has_permission?(module_name, action, target_employee)
  end

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      raise NoMethodError, "You must define #resolve in #{self.class}"
    end

    protected

    attr_reader :user, :scope

    # Utility method to filter a query scope based on user permission scopes
    def filter_by_permission_scope(module_name, action)
      return scope.none unless user

      # Determine target class whether scope is a Class or an ActiveRecord::Relation
      klass = scope.respond_to?(:klass) ? scope.klass : scope

      # SUPER_ADMIN gets everything
      return scope.all if user.role == 'SUPER_ADMIN'

      role_key = user.role.to_s.upcase
      permissions_map = Authorizable::DEFAULT_ROLE_PERMISSIONS[role_key]
      return scope.none unless permissions_map

      p_scope = permissions_map["#{module_name}.#{action}"]
      return scope.none unless p_scope

      case p_scope
      when 'GLOBAL', 'COMPANY'
        scope.all
      when 'BRANCH'
        return scope.none unless user.employee
        scope.where(branchId: user.employee.branchId)
      when 'DEPARTMENT'
        return scope.none unless user.employee
        scope.where(departmentId: user.employee.departmentId)
      when 'TEAM'
        return scope.none unless user.employee
        # Target table could be Employee itself or another table referencing Employee
        if klass == Employee
          scope.where("managerId = ? OR id = ?", user.employee.id, user.employee.id)
        elsif klass.column_names.include?('employeeId')
          # Joins employee table to check manager
          scope.joins(:employee).where("employees.managerId = ? OR employees.id = ?", user.employee.id, user.employee.id)
        else
          scope.none
        end
      when 'SELF'
        if klass == User
          scope.where(id: user.id)
        elsif klass == Employee
          return scope.none unless user.employee
          scope.where(id: user.employee.id)
        elsif klass.column_names.include?('employeeId')
          return scope.none unless user.employee
          scope.where(employeeId: user.employee.id)
        elsif klass.column_names.include?('userId')
          scope.where(userId: user.id)
        else
          scope.none
        end
      else
        scope.none
      end
    end
  end
end
