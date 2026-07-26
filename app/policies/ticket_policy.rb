class TicketPolicy < ApplicationPolicy
  def create?
    user.present?
  end

  def update_status?
    user.present?
  end
end
