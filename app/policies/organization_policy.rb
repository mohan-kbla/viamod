class OrganizationPolicy < ApplicationPolicy
  def show?
    # Any logged in employee can view company details
    user.present?
  end

  def update?
    # Only admins or roles with settings update permission can update company profile
    has_permission?('settings', 'update')
  end

  def edit?
    update?
  end
end
