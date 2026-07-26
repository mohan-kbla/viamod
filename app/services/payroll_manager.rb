class PayrollManager
  # Generate monthly payroll for all active employees
  def self.generate(month, year)
    employees = Employee.joins(:user).where(dateOfExit: nil)
    
    payrolls_count = 0
    Payroll.transaction do
      employees.each do |emp|
        basic = emp.salary.to_f
        hra = basic * 0.40
        da = basic * 0.10
        gross = basic + hra + da
        
        pf = basic * 0.12
        esi = gross < 21000 ? gross * 0.0075 : 0.0
        tds = gross > 50000 ? gross * 0.10 : 0.0
        pt = 200.0
        
        total_deductions = pf + esi + tds + pt
        net = gross - total_deductions
        
        payroll = Payroll.find_or_initialize_by(
          employeeId: emp.id,
          month: month,
          year: year
        )
        
        payroll.update!(
          basicSalary: basic,
          hra: hra,
          da: da,
          allowances: 0.0,
          overtime: 0.0,
          grossSalary: gross,
          pf: pf,
          esi: esi,
          tds: tds,
          professionalTax: pt,
          otherDeductions: 0.0,
          totalDeductions: total_deductions,
          netSalary: net,
          status: 'PROCESSED'
        )
        
        payrolls_count += 1
        
        # Send payslip email asynchronously
        if emp.user&.email.present?
          PayslipMailer.payslip_email(payroll).deliver_later rescue nil
        end
      end
    end
    
    payrolls_count
  end

  # Aggregate payroll statistics for a specific month and year
  def self.get_stats(month, year)
    records = Payroll.where(month: month, year: year)
    {
      total: records.count,
      grossTotal: records.sum(:grossSalary).to_f,
      deductionsTotal: records.sum(:totalDeductions).to_f,
      netTotal: records.sum(:netSalary).to_f
    }
  end

  # Mark a processed payroll as paid
  def self.mark_as_paid(id)
    payroll = Payroll.find(id)
    payroll.update!(status: 'PAID', paidAt: Time.now)
    payroll
  end
end
