class ImportRecordPolicy < ApplicationPolicy
  def update?
    user.present?
  end
end
