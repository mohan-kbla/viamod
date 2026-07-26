module Authorizable
  extend ActiveSupport::Concern

  # Scope hierarchy definition
  SCOPES = {
    'SELF' => 1,
    'TEAM' => 2,
    'DEPARTMENT' => 3,
    'BRANCH' => 4,
    'COMPANY' => 5,
    'GLOBAL' => 6
  }.freeze

  # Default permission fallbacks mapping "role" -> { "module.action" -> "scope" }
  DEFAULT_ROLE_PERMISSIONS = {
    'ADMIN' => {
      'dashboard.read' => 'GLOBAL', 'employees.read' => 'GLOBAL', 'employees.create' => 'GLOBAL',
      'employees.update' => 'GLOBAL', 'employees.delete' => 'GLOBAL',
      'attendance.read' => 'GLOBAL', 'attendance.create' => 'GLOBAL', 'attendance.update' => 'GLOBAL',
      'leaves.read' => 'GLOBAL', 'leaves.create' => 'GLOBAL', 'leaves.update' => 'GLOBAL', 'leaves.approve' => 'GLOBAL',
      'payroll.read' => 'GLOBAL', 'payroll.create' => 'GLOBAL', 'payroll.update' => 'GLOBAL',
      'recruitment.read' => 'GLOBAL', 'recruitment.create' => 'GLOBAL', 'recruitment.update' => 'GLOBAL',
      'holidays.read' => 'GLOBAL', 'holidays.create' => 'GLOBAL', 'holidays.update' => 'GLOBAL', 'holidays.delete' => 'GLOBAL',
      'departments.read' => 'GLOBAL', 'departments.create' => 'GLOBAL', 'departments.update' => 'GLOBAL',
      'branches.read' => 'GLOBAL', 'branches.create' => 'GLOBAL', 'branches.update' => 'GLOBAL',
      'roles.read' => 'GLOBAL', 'roles.create' => 'GLOBAL', 'roles.update' => 'GLOBAL',
      'finance.read' => 'GLOBAL', 'finance.create' => 'GLOBAL', 'finance.update' => 'GLOBAL',
      'analytics.read' => 'GLOBAL', 'reports.read' => 'GLOBAL', 'settings.read' => 'GLOBAL', 'settings.update' => 'GLOBAL',
      'bpo.read' => 'GLOBAL', 'bpo.create' => 'GLOBAL', 'bpo.update' => 'GLOBAL',
      'field-tracking.read' => 'GLOBAL', 'field-tracking.create' => 'GLOBAL',
      'profile.read' => 'GLOBAL', 'profile.update' => 'GLOBAL',
      'ai-insights.read' => 'GLOBAL', 'applications.read' => 'GLOBAL',
      'performance.read' => 'GLOBAL', 'training.read' => 'GLOBAL',
      'training.create' => 'GLOBAL', 'training.update' => 'GLOBAL', 'training.delete' => 'GLOBAL',
      'shifts.read' => 'GLOBAL', 'audit.read' => 'GLOBAL',
      'vendors.read' => 'GLOBAL', 'clients.read' => 'GLOBAL',
      'rate-cards.read' => 'GLOBAL', 'kra.read' => 'GLOBAL',
      'import.read' => 'GLOBAL', 'import.create' => 'GLOBAL', 'import.update' => 'GLOBAL', 'import.delete' => 'GLOBAL'
    },
    'HR_MANAGER' => {
      'dashboard.read' => 'COMPANY', 'employees.read' => 'COMPANY', 'employees.create' => 'COMPANY', 'employees.update' => 'COMPANY',
      'attendance.read' => 'COMPANY', 'attendance.create' => 'COMPANY', 'attendance.update' => 'COMPANY',
      'leaves.read' => 'COMPANY', 'leaves.create' => 'COMPANY', 'leaves.update' => 'COMPANY', 'leaves.approve' => 'COMPANY',
      'payroll.read' => 'COMPANY', 'recruitment.read' => 'COMPANY', 'recruitment.create' => 'COMPANY', 'recruitment.update' => 'COMPANY',
      'holidays.read' => 'COMPANY', 'holidays.create' => 'COMPANY', 'holidays.update' => 'COMPANY', 'holidays.delete' => 'COMPANY',
      'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'analytics.read' => 'COMPANY', 'reports.read' => 'COMPANY', 'settings.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF',
      'performance.read' => 'COMPANY', 'training.read' => 'COMPANY', 'shifts.read' => 'COMPANY',
      'training.create' => 'COMPANY', 'training.update' => 'COMPANY', 'training.delete' => 'COMPANY',
      'import.read' => 'COMPANY', 'import.create' => 'COMPANY', 'import.update' => 'COMPANY',
      'applications.read' => 'COMPANY', 'applications.update' => 'COMPANY', 'ai-insights.read' => 'COMPANY'
    },
    'HR_EXECUTIVE' => {
      'dashboard.read' => 'DEPARTMENT', 'employees.read' => 'DEPARTMENT', 'employees.create' => 'DEPARTMENT',
      'attendance.read' => 'DEPARTMENT', 'attendance.create' => 'DEPARTMENT',
      'leaves.read' => 'DEPARTMENT', 'leaves.create' => 'DEPARTMENT', 'leaves.approve' => 'DEPARTMENT',
      'recruitment.read' => 'DEPARTMENT', 'recruitment.create' => 'DEPARTMENT',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF'
    },
    'BPO_MANAGER' => {
      'dashboard.read' => 'COMPANY', 'bpo.read' => 'COMPANY', 'bpo.create' => 'COMPANY', 'bpo.update' => 'COMPANY',
      'analytics.read' => 'COMPANY', 'reports.read' => 'COMPANY',
      'import.read' => 'COMPANY', 'import.create' => 'COMPANY', 'import.update' => 'COMPANY', 'import.delete' => 'COMPANY',
      'attendance.read' => 'COMPANY', 'leaves.read' => 'COMPANY',
      'employees.read' => 'COMPANY', 'employees.create' => 'COMPANY', 'employees.update' => 'COMPANY',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF'
    },
    'BPO_AGENT' => {
      'dashboard.read' => 'SELF', 'bpo.read' => 'SELF',
      'attendance.read' => 'SELF', 'leaves.read' => 'SELF', 'leaves.create' => 'SELF',
      'employees.read' => 'SELF',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF'
    },
    'TEAM_LEAD' => {
      'dashboard.read' => 'TEAM', 'employees.read' => 'TEAM',
      'attendance.read' => 'TEAM', 'attendance.create' => 'TEAM', 'attendance.update' => 'TEAM', 'leaves.read' => 'TEAM', 'leaves.approve' => 'TEAM',
      'payroll.read' => 'TEAM', 'analytics.read' => 'TEAM',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF',
      'performance.read' => 'TEAM', 'shifts.read' => 'TEAM'
    },
    'EMPLOYEE' => {
      'dashboard.read' => 'SELF', 'attendance.read' => 'SELF', 'attendance.create' => 'SELF',
      'leaves.read' => 'SELF', 'leaves.create' => 'SELF',
      'payroll.read' => 'SELF', 'holidays.read' => 'COMPANY',
      'employees.read' => 'SELF', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF',
      'notifications.read' => 'SELF',
      'training.read' => 'SELF', 'training.update' => 'SELF'
    },
    'FIELD_EXECUTIVE' => {
      'dashboard.read' => 'SELF', 'field-tracking.read' => 'SELF', 'field-tracking.create' => 'SELF', 'field-tracking.update' => 'SELF',
      'attendance.read' => 'SELF', 'attendance.create' => 'SELF',
      'leaves.read' => 'SELF', 'leaves.create' => 'SELF',
      'employees.read' => 'SELF', 'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF',
      'training.read' => 'SELF', 'training.update' => 'SELF',
      'notifications.read' => 'SELF'
    },
    'FINANCE_MANAGER' => {
      'dashboard.read' => 'COMPANY', 'finance.read' => 'COMPANY', 'finance.create' => 'COMPANY', 'finance.update' => 'COMPANY',
      'payroll.read' => 'COMPANY', 'payroll.create' => 'COMPANY', 'payroll.update' => 'COMPANY',
      'analytics.read' => 'COMPANY', 'reports.read' => 'COMPANY',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'profile.read' => 'SELF', 'profile.update' => 'SELF',
      'employees.read' => 'COMPANY'
    },
    'RECRUITER' => {
      'dashboard.read' => 'COMPANY', 'recruitment.read' => 'COMPANY', 'recruitment.create' => 'COMPANY', 'recruitment.update' => 'COMPANY',
      'applications.read' => 'COMPANY', 'applications.create' => 'COMPANY', 'applications.update' => 'COMPANY',
      'employees.read' => 'COMPANY', 'reports.read' => 'COMPANY', 'analytics.read' => 'COMPANY',
      'holidays.read' => 'COMPANY', 'departments.read' => 'COMPANY', 'branches.read' => 'COMPANY', 'roles.read' => 'COMPANY',
      'attendance.read' => 'SELF', 'leaves.read' => 'SELF', 'leaves.create' => 'SELF',
      'profile.read' => 'SELF', 'profile.update' => 'SELF'
    }
  }.freeze

  def has_permission?(module_name, action, target_employee = nil)
    # SUPER_ADMIN bypasses all permission checks
    return true if role.to_s.upcase == 'SUPER_ADMIN'

    # Get user role string from enum representation (e.g. "hr_manager" -> "HR_MANAGER")
    role_key = role.to_s.upcase
    permissions_map = DEFAULT_ROLE_PERMISSIONS[role_key]
    return false unless permissions_map

    scope = permissions_map["#{module_name}.#{action}"]
    return false unless scope

    # If target is nil, we only check if the user has at least some scope access
    return true if target_employee.nil?

    # Evaluate scope constraints against target employee
    case scope
    when 'GLOBAL', 'COMPANY'
      true
    when 'BRANCH'
      employee && target_employee.branchId == employee.branchId
    when 'DEPARTMENT'
      employee && target_employee.departmentId == employee.departmentId
    when 'TEAM'
      # Reports to user or user is target's manager
      employee && (target_employee.managerId == employee.id || target_employee.id == employee.id)
    when 'SELF'
      employee && target_employee.id == employee.id
    else
      false
    end
  end
end
