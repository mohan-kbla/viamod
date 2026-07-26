class ImportSchemaPolicy < ApplicationPolicy
  def create?
    user.present?
  end
end
