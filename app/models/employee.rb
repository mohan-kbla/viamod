class Employee < ApplicationRecord
  self.table_name = 'employees'
  self.primary_key = 'id'

  before_create :generate_uuid

  def self.ransackable_attributes(auth_object = nil)
    ["employeeId", "designation", "employmentType", "createdAt", "departmentId", "branchId"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["user", "department", "branch"]
  end

  belongs_to :branch, class_name: 'Branch', foreign_key: 'branchId', optional: true
  belongs_to :department, class_name: 'Department', foreign_key: 'departmentId'
  belongs_to :manager, class_name: 'Employee', foreign_key: 'managerId', optional: true
  belongs_to :user, class_name: 'User', foreign_key: 'userId'
  accepts_nested_attributes_for :user
  belongs_to :work_location_rel, class_name: 'WorkLocation', foreign_key: 'workLocationId', optional: true

  has_many :asset_assignments, class_name: 'AssetAssignment', foreign_key: 'employeeId', dependent: :destroy
  has_many :attendance_regularizations, class_name: 'AttendanceRegularization', foreign_key: 'employeeId', dependent: :destroy
  has_many :attendances, class_name: 'Attendance', foreign_key: 'employeeId', dependent: :destroy
  has_many :employee_documents, class_name: 'EmployeeDocument', foreign_key: 'employeeId', dependent: :destroy
  has_many :employee_educations, class_name: 'EmployeeEducation', foreign_key: 'employeeId', dependent: :destroy
  has_many :employee_experiences, class_name: 'EmployeeExperience', foreign_key: 'employeeId', dependent: :destroy
  has_many :employee_trainings, class_name: 'EmployeeTraining', foreign_key: 'employeeId', dependent: :destroy
  has_many :expenses, class_name: 'Expense', foreign_key: 'employeeId', dependent: :destroy
  has_many :field_attendances, class_name: 'FieldAttendance', foreign_key: 'employeeId', dependent: :destroy
  has_many :field_locations, class_name: 'FieldLocation', foreign_key: 'employeeId', dependent: :destroy
  has_many :field_visits, class_name: 'FieldVisit', foreign_key: 'employeeId', dependent: :destroy
  has_many :job_applications, class_name: 'JobApplication', foreign_key: 'assignedToId', dependent: :destroy
  has_many :leave_balances, class_name: 'LeaveBalance', foreign_key: 'employeeId', dependent: :destroy
  has_many :leave_requests, class_name: 'LeaveRequest', foreign_key: 'employeeId', dependent: :destroy
  has_many :payrolls, class_name: 'Payroll', foreign_key: 'employeeId', dependent: :destroy
  has_many :performance_reviews, class_name: 'PerformanceReview', foreign_key: 'employeeId', dependent: :destroy
  has_many :quarterly_goals, class_name: 'QuarterlyGoal', foreign_key: 'employeeId', dependent: :destroy
  has_many :shift_schedules, class_name: 'ShiftSchedule', foreign_key: 'employeeId', dependent: :destroy
  has_many :assigned_tasks, class_name: 'Task', foreign_key: 'assigneeId', dependent: :nullify
  has_many :reported_tasks, class_name: 'Task', foreign_key: 'reporterId', dependent: :nullify
  has_and_belongs_to_many :tagged_tasks, class_name: 'Task', join_table: '_tasktaggedemployees', foreign_key: 'A', association_foreign_key: 'B'

  private
  def generate_uuid
    self.id = SecureRandom.uuid if id.blank?
  end
end
