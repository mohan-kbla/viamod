class BpoAgentPolicy < ApplicationPolicy
  def create?
    user.present? && (user.role.to_s.upcase == 'SUPER_ADMIN' || user.role.to_s.upcase == 'ADMIN')
  end
end
