class PayslipMailer < ApplicationMailer
  default from: 'no-reply@viamod.com'

  def payslip_email(payroll)
    @payroll = payroll
    @employee = payroll.employee
    @user = @employee.user
    
    @month_names = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
    
    mail(
      to: @user.email,
      subject: "Payslip Generated for #{@month_names[@payroll.month - 1]} #{@payroll.year}"
    )
  end
end
