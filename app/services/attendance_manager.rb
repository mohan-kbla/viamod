class AttendanceManager
  # Evaluate daily status based on approved leaves, holidays, weekends, and hours worked
  def self.evaluate_status(employee_id, date, work_hours)
    # 1. Check for approved leave
    leave = LeaveRequest.find_by(
      employeeId: employee_id,
      status: 'APPROVED',
      fromDate: ..date,
      toDate: date..
    )
    if leave
      return { status: 'ON_LEAVE', notes: "Approved leave: #{leave.leaveType}" }
    end

    # 2. Check for holiday
    holiday = Holiday.find_by(date: date.to_s)
    if holiday
      return { status: 'HOLIDAY', notes: "Holiday: #{holiday.name}" }
    end

    # 3. Check weekends (Saturday/Sunday)
    if date.saturday? || date.sunday?
      return { status: 'HOLIDAY', notes: "Weekly off" }
    end

    # 4. Fetch active attendance rule
    rule = AttendanceRule.where(isActive: true)
                         .where("effectiveDate <= ?", date.to_s)
                         .order(effectiveDate: :desc)
                         .first

    full_day_hours = rule ? rule.fullDayHours.to_f : 8.0
    half_day_hours = rule ? rule.halfDayHours.to_f : 4.0
    grace_period_hours = rule ? (rule.gracePeriodMins.to_f / 60.0) : 0.0

    effective_hours = work_hours + grace_period_hours

    if effective_hours >= full_day_hours
      { status: 'PRESENT', notes: 'Completed minimum required hours for full-day attendance.' }
    elsif effective_hours >= half_day_hours
      { status: 'HALF_DAY', notes: "Worked #{work_hours.round(2)} hours. Full-day minimum requirement is #{full_day_hours} hours." }
    else
      { status: 'ABSENT', notes: "Worked only #{work_hours.round(2)} hours. Minimum #{half_day_hours} hours required for half-day attendance." }
    end
  end

  # Perform Check-In
  def self.check_in(employee_id, latitude = nil, longitude = nil, source = 'manual')
    today = Date.today
    now = Time.now

    Attendance.transaction do
      # Find or create today's Attendance header
      attendance = Attendance.find_or_create_by!(employeeId: employee_id, date: today) do |att|
        att.checkIn = now
        att.status = 'PRESENT'
        att.source = source
        att.latitude = latitude
        att.longitude = longitude
      end

      # Find if there is an open log
      open_log = AttendanceLog.find_by(attendanceId: attendance.id, checkOut: nil)
      unless open_log
        AttendanceLog.create!(
          attendanceId: attendance.id,
          checkIn: now,
          source: source,
          latitude: latitude,
          longitude: longitude
        )
      end

      attendance
    end
  end

  # Perform Check-Out
  def self.check_out(employee_id)
    today = Date.today
    now = Time.now

    Attendance.transaction do
      attendance = Attendance.find_by(employeeId: employee_id, date: today)
      return nil unless attendance

      # Close the open log
      open_log = AttendanceLog.find_by(attendanceId: attendance.id, checkOut: nil)
      if open_log
        open_log.update!(checkOut: now)
      end

      # Sum total work hours from completed logs
      logs = AttendanceLog.where(attendanceId: attendance.id).where.not(checkOut: nil)
      total_seconds = logs.sum { |l| l.checkOut - l.checkIn }
      total_hours = (total_seconds / 3600.0).round(2)

      # Evaluate daily status
      evaluation = evaluate_status(employee_id, today, total_hours)

      # Update Attendance header
      attendance.update!(
        checkOut: now,
        workHours: total_hours,
        status: evaluation[:status],
        notes: attendance.notes.present? ? "#{attendance.notes} | #{evaluation[:notes]}" : evaluation[:notes]
      )

      attendance
    end
  end
end
