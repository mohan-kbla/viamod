class LeaveManager
  QUARTERLY_TYPES = ['SICK', 'CASUAL', 'PAID'].freeze

  # Return the fiscal quarter (Q1: Apr-Jun, Q2: Jul-Sep, Q3: Oct-Dec, Q4: Jan-Mar)
  def self.get_quarter_info(date)
    month = date.month
    year = date.year

    if month >= 4 && month <= 6
      { quarter: 1, year: year }
    elsif month >= 7 && month <= 9
      { quarter: 2, year: year }
    elsif month >= 10 && month <= 12
      { quarter: 3, year: year }
    else # Jan-Mar is Q4 of the previous calendar year's fiscal year
      { quarter: 4, year: year - 1 }
    end
  end

  def self.get_previous_quarter(quarter, year)
    if quarter == 1
      { quarter: 4, year: year - 1 }
    else
      { quarter: quarter - 1, year: year }
    end
  end

  # Auto-credit quarterly balances based on eligibility rules
  def self.ensure_quarterly_balances(employee_id, quarter, year)
    employee = Employee.find_by(id: employee_id)
    return unless employee

    # Determine quarter start date to verify tenure eligibility
    quarter_start_month = case quarter
                          when 1 then 4 # April
                          when 2 then 7 # July
                          when 3 then 10 # October
                          when 4 then 1 # January
                          end
    quarter_start_year = (quarter == 4) ? year + 1 : year
    quarter_start_date = Date.new(quarter_start_year, quarter_start_month, 1)

    is_active = (employee.user&.status.to_s.upcase == 'ACTIVE') && !employee.isArchived
    
    joining_date = if employee.dateOfJoining.is_a?(String)
                     Date.parse(employee.dateOfJoining)
                   else
                     employee.dateOfJoining
                   end rescue nil

    is_eligible = is_active && joining_date && (joining_date < quarter_start_date)

    QUARTERLY_TYPES.each do |leave_type|
      existing = LeaveBalance.find_by(
        employeeId: employee_id,
        leaveType: leave_type,
        quarter: quarter,
        year: year
      )

      correct_credits = is_eligible ? 1 : 0

      if existing.nil?
        # Determine carry-forward for PAID (PL) leaves only
        carried = 0
        if leave_type == 'PAID'
          prev = get_previous_quarter(quarter, year)
          prev_bal = LeaveBalance.find_by(
            employeeId: employee_id,
            leaveType: 'PAID',
            quarter: prev[:quarter],
            year: prev[:year]
          )
          if prev_bal
            carried = [0, prev_bal.credited + prev_bal.carried - prev_bal.used].max
          end
        end

        LeaveBalance.create!(
          employeeId: employee_id,
          leaveType: leave_type,
          quarter: quarter,
          year: year,
          credited: correct_credits,
          carried: carried,
          used: 0
        )
      else
        # Update credited amount in case active tenure changed
        if existing.credited != correct_credits
          existing.update!(credited: correct_credits)
        end
      end
    end
  end

  # Validate leave applications before saving
  def self.validate_application(employee_id, leave_type, from_date, to_date, total_days)
    raise StandardError, "Invalid date range" if total_days < 1

    # Sick leave cannot be in the future
    if leave_type == 'SICK' && from_date > Date.today
      raise StandardError, "Sick Leave cannot be applied for future dates. It can only be applied for today or past dates."
    end

    # Check for overlapping requests
    overlapping = LeaveRequest.where(employeeId: employee_id)
                               .where.not(status: ['REJECTED', 'CANCELLED'])
                               .where("fromDate <= ? AND toDate >= ?", to_date, from_date)
                               .first
    if overlapping
      raise StandardError, "You already have an active leave request overlapping with the selected dates."
    end

    # Balance verification
    unless ['UNPAID', 'WFH'].include?(leave_type)
      if QUARTERLY_TYPES.include?(leave_type)
        q_info = get_quarter_info(from_date)
        ensure_quarterly_balances(employee_id, q_info[:quarter], q_info[:year])

        bal = LeaveBalance.find_by(
          employeeId: employee_id,
          leaveType: leave_type,
          quarter: q_info[:quarter],
          year: q_info[:year]
        )

        remaining = bal ? (bal.credited + bal.carried - bal.used) : 0
        if remaining < total_days
          if bal && bal.credited == 0 && bal.carried == 0
            raise StandardError, "You are not eligible for #{leave_type} leave allocation this quarter as you joined during this quarter."
          end
          raise StandardError, "Insufficient #{leave_type} leave balance. Available: #{remaining} day(s), requested: #{total_days} day(s)."
        end
      else
        # Annual policies
        policies = get_annual_balances(employee_id)
        bal = policies.find { |p| p[:type] == leave_type }
        
        raise StandardError, "No leave policy found for #{leave_type}" unless bal

        if bal[:remaining] < total_days
          raise StandardError, "Insufficient #{leave_type} leave balance. Available: #{bal[:remaining]} day(s), requested: #{total_days} day(s)."
        end
      end
    end
  end

  # Approve Leave Request and deduct balance
  def self.approve(leave_request_id, approver_user_id)
    LeaveRequest.transaction do
      leave = LeaveRequest.find(leave_request_id)
      return if leave.status == 'APPROVED'

      if QUARTERLY_TYPES.include?(leave.leaveType)
        q_info = get_quarter_info(leave.fromDate.to_date)
        ensure_quarterly_balances(leave.employeeId, q_info[:quarter], q_info[:year])

        bal = LeaveBalance.find_by!(
          employeeId: leave.employeeId,
          leaveType: leave.leaveType,
          quarter: q_info[:quarter],
          year: q_info[:year]
        )

        remaining = bal.credited + bal.carried - bal.used
        if remaining < leave.totalDays
          raise StandardError, "Cannot approve: insufficient #{leave.leaveType} balance (#{remaining} remaining, #{leave.totalDays} requested)."
        end

        bal.update!(used: bal.used + leave.totalDays)
      end

      leave.update!(
        status: 'APPROVED',
        approvedBy: approver_user_id,
        approvedAt: Time.now
      )
      leave
    end
  end

  # Approve Cancellation and refund balance
  def self.approve_cancellation(leave_request_id, approver_user_id)
    LeaveRequest.transaction do
      leave = LeaveRequest.find(leave_request_id)
      return unless leave.status == 'CANCELLATION_REQUESTED'

      if QUARTERLY_TYPES.include?(leave.leaveType)
        q_info = get_quarter_info(leave.fromDate.to_date)
        
        bal = LeaveBalance.find_by(
          employeeId: leave.employeeId,
          leaveType: leave.leaveType,
          quarter: q_info[:quarter],
          year: q_info[:year]
        )

        if bal
          bal.update!(used: [0, bal.used - leave.totalDays].max)
        end
      end

      leave.update!(
        status: 'CANCELLED',
        approvedBy: approver_user_id,
        approvedAt: Time.now
      )
      leave
    end
  end

  # Retrieve unified list of leave balances (quarterly and annual)
  def self.get_balances(employee_id)
    now = Date.today
    q_info = get_quarter_info(now)

    ensure_quarterly_balances(employee_id, q_info[:quarter], q_info[:year])

    quarterly_balances = LeaveBalance.where(
      employeeId: employee_id,
      quarter: q_info[:quarter],
      year: q_info[:year]
    )

    result = []

    # Map quarterly types
    QUARTERLY_TYPES.each do |lt|
      bal = quarterly_balances.find { |b| b.leaveType == lt }
      if bal
        result << {
          type: lt,
          total: bal.credited + bal.carried,
          credited: bal.credited,
          carried: bal.carried,
          used: bal.used,
          remaining: [0, bal.credited + bal.carried - bal.used].max,
          quarter: q_info[:quarter],
          year: q_info[:year],
          is_quarterly: true
        }
      end
    end

    # Map annual types
    get_annual_balances(employee_id).each do |ab|
      result << ab.merge(is_quarterly: false)
    end

    result
  end

  # Fallback for annual policy balances calculation
  def self.get_annual_balances(employee_id)
    policies = LeavePolicy.all
    used_sums = LeaveRequest.where(employeeId: employee_id, status: 'APPROVED')
                             .group(:leaveType)
                             .sum(:totalDays)

    policies.reject { |p| QUARTERLY_TYPES.include?(p.leaveType) }.map do |p|
      used = used_sums[p.leaveType] || 0
      {
        type: p.leaveType,
        total: p.totalDays,
        used: used,
        remaining: [0, p.totalDays - used].max
      }
    end
  end
end
