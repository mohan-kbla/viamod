# Preview all emails at http://localhost:3000/rails/mailers/payslip_mailer
class PayslipMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/payslip_mailer/payslip_email
  def payslip_email
    PayslipMailer.payslip_email
  end
end
