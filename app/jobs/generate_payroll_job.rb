class GeneratePayrollJob < ApplicationJob
  queue_as :default

  def perform(month, year)
    PayrollManager.generate(month, year)
  end
end
