# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_07_25_006700) do
  create_table "_tasktaggedemployees", id: false, force: :cascade do |t|
    t.string "A", limit: 191, null: false
    t.string "B", limit: 191, null: false
    t.index ["A", "B"], name: "_TaskTaggedEmployees_AB_unique", unique: true
    t.index ["B"], name: "_TaskTaggedEmployees_B_index"
  end

  create_table "ai_insights", id: :string, force: :cascade do |t|
    t.string "category", limit: 191, null: false
    t.decimal "confidence", precision: 5, scale: 2, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "details"
    t.string "status", limit: 191, default: "NEW", null: false
    t.text "summary", null: false
    t.string "title", limit: 191, null: false
    t.datetime "updatedAt", null: false
  end

  create_table "asset_assignments", id: :string, force: :cascade do |t|
    t.string "assetId", limit: 191, null: false
    t.datetime "assignedAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "employeeId", limit: 191, null: false
    t.string "notes", limit: 191
    t.datetime "returnedAt"
    t.index ["assetId"], name: "asset_assignments_assetId_fkey"
    t.index ["employeeId"], name: "asset_assignments_employeeId_fkey"
  end

  create_table "assets", id: :string, force: :cascade do |t|
    t.string "category", limit: 191, null: false
    t.string "condition", limit: 191, default: "Good", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.boolean "isAvailable", default: true, null: false
    t.string "name", limit: 191, null: false
    t.datetime "purchaseDate"
    t.decimal "purchasePrice", precision: 12, scale: 2
    t.string "serialNumber", limit: 191
    t.datetime "updatedAt", null: false
    t.index ["serialNumber"], name: "assets_serialNumber_key", unique: true
  end

  create_table "attendance", id: :string, force: :cascade do |t|
    t.datetime "checkIn"
    t.datetime "checkOut"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "date", null: false
    t.string "employeeId", limit: 191, null: false
    t.decimal "latitude", precision: 10, scale: 8
    t.decimal "longitude", precision: 11, scale: 8
    t.string "notes", limit: 191
    t.decimal "overtime", precision: 4, scale: 2
    t.string "source", limit: 191
    t.string "status", default: "PRESENT", null: false
    t.datetime "updatedAt", null: false
    t.decimal "workHours", precision: 4, scale: 2
    t.index ["employeeId", "date"], name: "attendance_employeeId_date_key", unique: true
  end

  create_table "attendance_devices", id: :string, force: :cascade do |t|
    t.string "branchId", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "ipAddress", limit: 191
    t.string "name", limit: 191, null: false
    t.string "serialNumber", limit: 191, null: false
    t.string "status", default: "ACTIVE", null: false
    t.datetime "updatedAt", null: false
    t.index ["branchId"], name: "attendance_devices_branchId_fkey"
    t.index ["serialNumber"], name: "attendance_devices_serialNumber_key", unique: true
  end

  create_table "attendance_logs", id: :string, force: :cascade do |t|
    t.string "attendanceId", limit: 191, null: false
    t.datetime "checkIn", null: false
    t.datetime "checkOut"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.decimal "latitude", precision: 10, scale: 8
    t.decimal "longitude", precision: 11, scale: 8
    t.string "source", limit: 191
    t.datetime "updatedAt", null: false
    t.index ["attendanceId"], name: "attendance_logs_attendanceId_fkey"
  end

  create_table "attendance_regularizations", id: :string, force: :cascade do |t|
    t.datetime "approvedAt"
    t.string "approvedBy", limit: 191
    t.datetime "checkIn"
    t.datetime "checkOut"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "date", null: false
    t.string "employeeId", limit: 191, null: false
    t.text "reason"
    t.text "rejectedReason"
    t.string "status", default: "PENDING", null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "attendance_regularizations_employeeId_idx"
  end

  create_table "attendance_rules", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "effectiveDate", null: false
    t.decimal "fullDayHours", precision: 4, scale: 2, null: false
    t.integer "gracePeriodMins", default: 0, null: false
    t.decimal "halfDayHours", precision: 4, scale: 2, null: false
    t.boolean "isActive", default: true, null: false
    t.datetime "updatedAt", null: false
  end

  create_table "audit_logs", id: :string, force: :cascade do |t|
    t.string "action", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "details"
    t.string "entity", limit: 191, null: false
    t.string "entityId", limit: 191
    t.string "ipAddress", limit: 191
    t.string "userId", limit: 191, null: false
    t.index ["userId"], name: "audit_logs_userId_fkey"
  end

  create_table "bpo_agents", id: :string, force: :cascade do |t|
    t.string "avgHandleTime", limit: 191
    t.string "campaignId", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.decimal "csatScore", precision: 2, scale: 1
    t.string "employeeId", limit: 191, null: false
    t.integer "qualityScore"
    t.string "status", default: "OFFLINE", null: false
    t.integer "totalCalls", default: 0, null: false
    t.datetime "updatedAt", null: false
    t.index ["campaignId"], name: "bpo_agents_campaignId_fkey"
  end

  create_table "bpo_campaigns", id: :string, force: :cascade do |t|
    t.string "client", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.datetime "endDate"
    t.boolean "isActive", default: true, null: false
    t.string "name", limit: 191, null: false
    t.string "responseTarget", limit: 191
    t.decimal "slaTarget", precision: 5, scale: 2, null: false
    t.datetime "startDate", null: false
    t.string "type", limit: 191, default: "Voice", null: false
    t.datetime "updatedAt", null: false
  end

  create_table "branches", id: :string, force: :cascade do |t|
    t.text "address"
    t.string "city", limit: 191, null: false
    t.string "code", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "name", limit: 191, null: false
    t.string "organizationId", limit: 191, null: false
    t.string "state", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["code"], name: "branches_code_key", unique: true
    t.index ["organizationId"], name: "branches_organizationId_fkey"
  end

  create_table "call_logs", id: :string, force: :cascade do |t|
    t.string "agentId", limit: 191, null: false
    t.string "callType", limit: 191, null: false
    t.datetime "calledAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "campaignId", limit: 191, null: false
    t.integer "csatRating"
    t.string "disposition", limit: 191
    t.integer "duration", null: false
    t.text "notes"
    t.string "recording", limit: 191
    t.integer "waitTime"
    t.index ["agentId"], name: "call_logs_agentId_fkey"
    t.index ["campaignId"], name: "call_logs_campaignId_fkey"
  end

  create_table "candidates", id: :string, force: :cascade do |t|
    t.decimal "aiScore", precision: 3, scale: 1
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "email", limit: 191, null: false
    t.datetime "interviewDate"
    t.string "jobPostingId", limit: 191, null: false
    t.string "name", limit: 191, null: false
    t.text "notes"
    t.string "phone", limit: 191
    t.integer "rating"
    t.string "resumeUrl", limit: 191
    t.string "stage", default: "APPLIED", null: false
    t.datetime "updatedAt", null: false
    t.index ["jobPostingId"], name: "candidates_jobPostingId_fkey"
  end

  create_table "chat_members", id: :string, force: :cascade do |t|
    t.string "chatId", limit: 191, null: false
    t.datetime "joinedAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "lastReadMessageId", limit: 191
    t.string "role", default: "MEMBER", null: false
    t.string "userId", limit: 191, null: false
    t.index ["chatId", "userId"], name: "chat_members_chatId_userId_key", unique: true
    t.index ["userId"], name: "chat_members_userId_fkey"
  end

  create_table "chat_messages", id: :string, force: :cascade do |t|
    t.string "chatId", limit: 191, null: false
    t.text "content", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "fileMimeType", limit: 191
    t.string "fileName", limit: 191
    t.integer "fileSize"
    t.string "fileUrl", limit: 191
    t.boolean "isDeletedForEveryone", default: false, null: false
    t.boolean "isEdited", default: false, null: false
    t.string "replyToId", limit: 191
    t.string "senderId", limit: 191
    t.string "type", default: "TEXT", null: false
    t.datetime "updatedAt", null: false
    t.index ["chatId"], name: "chat_messages_chatId_idx"
    t.index ["replyToId"], name: "chat_messages_replyToId_fkey"
    t.index ["senderId"], name: "chat_messages_senderId_fkey"
  end

  create_table "chats", id: :string, force: :cascade do |t|
    t.string "avatar", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "createdBy", limit: 191, null: false
    t.string "departmentId", limit: 191
    t.text "description"
    t.boolean "isArchived", default: false, null: false
    t.string "name", limit: 191
    t.boolean "onlyAdminsCanMessage", default: false, null: false
    t.string "projectId", limit: 191
    t.string "type", null: false
    t.datetime "updatedAt", null: false
    t.index ["departmentId"], name: "chats_departmentId_fkey"
    t.index ["projectId"], name: "chats_projectId_fkey"
    t.index ["type"], name: "chats_type_idx"
  end

  create_table "client_contacts", id: :string, force: :cascade do |t|
    t.string "clientId", limit: 191, null: false
    t.string "designation", limit: 191
    t.string "email", limit: 191, null: false
    t.boolean "isPrimary", default: false, null: false
    t.string "name", limit: 191, null: false
    t.string "phone", limit: 191
    t.index ["clientId"], name: "client_contacts_clientId_fkey"
  end

  create_table "clients", id: :string, force: :cascade do |t|
    t.string "billingCycle", limit: 191
    t.string "branchId", limit: 191, null: false
    t.string "city", limit: 191, null: false
    t.string "code", limit: 191, null: false
    t.string "contractTitle", limit: 191
    t.string "country", limit: 191, default: "India", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "currency", limit: 191
    t.datetime "endDate"
    t.string "gst", limit: 191
    t.string "industry", limit: 191, null: false
    t.string "manager", limit: 191, null: false
    t.string "name", limit: 191, null: false
    t.string "pan", limit: 191
    t.string "paymentTerms", limit: 191
    t.float "slaTarget"
    t.datetime "startDate"
    t.string "state", limit: 191
    t.string "status", limit: 191, default: "Active", null: false
    t.datetime "updatedAt", null: false
    t.string "website", limit: 191
    t.index ["code"], name: "clients_code_key", unique: true
  end

  create_table "company_policies", id: :string, force: :cascade do |t|
    t.text "content"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.boolean "isActive", default: true, null: false
    t.string "title", limit: 191, null: false
    t.datetime "updatedAt", null: false
  end

  create_table "courses", id: :string, force: :cascade do |t|
    t.string "category", limit: 191, null: false
    t.text "content"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.string "duration", limit: 191, null: false
    t.boolean "isActive", default: true, null: false
    t.string "level", limit: 191, default: "Beginner", null: false
    t.string "title", limit: 191, null: false
    t.datetime "updatedAt", null: false
  end

  create_table "custom_roles", id: :string, force: :cascade do |t|
    t.string "color", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.boolean "isSystem", default: false, null: false
    t.integer "level", default: 5, null: false
    t.string "name", limit: 191, null: false
    t.string "parentRoleId", limit: 191
    t.text "permissions", null: false
    t.datetime "updatedAt", null: false
    t.index ["name"], name: "custom_roles_name_key", unique: true
    t.index ["parentRoleId"], name: "custom_roles_parentRoleId_fkey"
  end

  create_table "departments", id: :string, force: :cascade do |t|
    t.string "code", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.string "headId", limit: 191
    t.string "name", limit: 191, null: false
    t.string "organizationId", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["code"], name: "departments_code_key", unique: true
    t.index ["organizationId"], name: "departments_organizationId_fkey"
  end

  create_table "designations", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.boolean "isActive", default: true, null: false
    t.string "title", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["title"], name: "designations_title_key", unique: true
  end

  create_table "employee_documents", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "employeeId", limit: 191, null: false
    t.integer "fileSize", null: false
    t.string "fileType", limit: 191, null: false
    t.string "fileUrl", limit: 191, null: false
    t.string "name", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "employee_documents_employeeId_fkey"
  end

  create_table "employee_educations", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "degree", limit: 191, null: false
    t.string "employeeId", limit: 191, null: false
    t.string "institution", limit: 191, null: false
    t.string "marks", limit: 191
    t.string "passingYear", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "employee_educations_employeeId_idx"
  end

  create_table "employee_experiences", id: :string, force: :cascade do |t|
    t.string "companyName", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.string "designation", limit: 191, null: false
    t.string "employeeId", limit: 191, null: false
    t.datetime "endDate"
    t.datetime "startDate"
    t.string "superiorContact", limit: 191
    t.string "superiorName", limit: 191
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "employee_experiences_employeeId_idx"
  end

  create_table "employee_trainings", id: :string, force: :cascade do |t|
    t.string "certificate", limit: 191
    t.datetime "completedAt"
    t.string "courseId", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "employeeId", limit: 191, null: false
    t.integer "progress", default: 0, null: false
    t.integer "score"
    t.datetime "startedAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.datetime "updatedAt", null: false
    t.index ["courseId"], name: "employee_trainings_courseId_fkey"
    t.index ["employeeId", "courseId"], name: "employee_trainings_employeeId_courseId_key", unique: true
  end

  create_table "employees", id: :string, force: :cascade do |t|
    t.string "aadharNumber", limit: 191
    t.text "address"
    t.string "bankAccount", limit: 191
    t.string "bankIfsc", limit: 191
    t.string "bankName", limit: 191
    t.string "bloodGroup", limit: 191
    t.string "branchId", limit: 191
    t.string "city", limit: 191
    t.datetime "confirmationDate"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "customFields"
    t.datetime "dateOfBirth"
    t.datetime "dateOfExit"
    t.datetime "dateOfJoining", null: false
    t.string "departmentId", limit: 191, null: false
    t.string "designation", limit: 191, null: false
    t.string "district", limit: 191
    t.string "draNumber", limit: 191
    t.string "emergencyContact", limit: 191
    t.string "emergencyContactName", limit: 191
    t.string "emergencyContactNumber", limit: 191
    t.string "employeeId", limit: 191, null: false
    t.text "employeeReview"
    t.string "employmentType", default: "FULL_TIME", null: false
    t.string "esiNumber", limit: 191
    t.string "fatherName", limit: 191
    t.string "gender"
    t.boolean "isArchived", default: false, null: false
    t.string "managerId", limit: 191
    t.string "maritalStatus", limit: 191
    t.string "middleName", limit: 191
    t.string "motherName", limit: 191
    t.string "nationality", limit: 191, default: "Indian"
    t.integer "noticePeriod"
    t.datetime "noticePeriodEndDate"
    t.string "panNumber", limit: 191
    t.text "permanentAddress"
    t.string "personalEmail", limit: 191
    t.string "pfNumber", limit: 191
    t.string "pinCode", limit: 191
    t.datetime "probationEndDate"
    t.datetime "pvcExpiryDate"
    t.string "pvcNumber", limit: 191
    t.string "religion", limit: 191
    t.string "reportingTo", limit: 191
    t.decimal "salary", precision: 12, scale: 2
    t.text "separationReason"
    t.string "separationType"
    t.string "spouseName", limit: 191
    t.string "state", limit: 191
    t.datetime "updatedAt", null: false
    t.string "userId", limit: 191, null: false
    t.string "verificationStatus", default: "PENDING", null: false
    t.string "workLocationId", limit: 191
    t.index ["branchId"], name: "employees_branchId_fkey"
    t.index ["departmentId"], name: "employees_departmentId_fkey"
    t.index ["employeeId"], name: "employees_employeeId_key", unique: true
    t.index ["managerId"], name: "employees_managerId_fkey"
    t.index ["userId"], name: "employees_userId_key", unique: true
    t.index ["workLocationId"], name: "employees_workLocationId_fkey"
  end

  create_table "expenses", id: :string, force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.datetime "approvedAt"
    t.string "approvedBy", limit: 191
    t.string "category", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "description", limit: 191, null: false
    t.string "employeeId", limit: 191, null: false
    t.string "receipt", limit: 191
    t.string "status", default: "PENDING", null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "expenses_employeeId_fkey"
  end

  create_table "field_attendance", id: :string, force: :cascade do |t|
    t.string "checkInAddress", limit: 191
    t.float "checkInLat"
    t.float "checkInLng"
    t.datetime "checkInTime"
    t.string "checkOutAddress", limit: 191
    t.float "checkOutLat"
    t.float "checkOutLng"
    t.datetime "checkOutTime"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "date", null: false
    t.string "employeeId", limit: 191, null: false
    t.string "fraudReason", limit: 191
    t.boolean "isFraudDetected", default: false, null: false
    t.string "selfieUrl", limit: 191
    t.float "totalDistance"
    t.float "totalHours"
    t.datetime "updatedAt", null: false
    t.index ["employeeId", "date"], name: "field_attendance_employeeId_date_key", unique: true
  end

  create_table "field_locations", id: :string, force: :cascade do |t|
    t.float "accuracy"
    t.text "address"
    t.float "altitude"
    t.float "batteryLevel"
    t.text "deviceInfo"
    t.string "employeeId", limit: 191, null: false
    t.float "heading"
    t.boolean "isMockGps", default: false, null: false
    t.boolean "isMoving", default: false, null: false
    t.float "latitude", null: false
    t.float "longitude", null: false
    t.datetime "recordedAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.float "speed"
    t.index ["employeeId", "recordedAt"], name: "field_locations_employeeId_recordedAt_idx"
  end

  create_table "field_visits", id: :string, force: :cascade do |t|
    t.datetime "checkInTime"
    t.datetime "checkOutTime"
    t.string "clientAddress", limit: 191
    t.string "clientName", limit: 191, null: false
    t.string "completedAddress", limit: 191
    t.float "completedLatitude"
    t.float "completedLongitude"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "documentUrls"
    t.integer "duration"
    t.string "employeeId", limit: 191, null: false
    t.string "geoFenceId", limit: 191
    t.float "latitude"
    t.float "longitude"
    t.text "meetingResponse"
    t.text "notes"
    t.text "photoUrls"
    t.string "reachedAddress", limit: 191
    t.float "reachedLatitude"
    t.float "reachedLongitude"
    t.datetime "scheduledAt"
    t.string "status", default: "PLANNED", null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "field_visits_employeeId_fkey"
  end

  create_table "geo_fences", id: :string, force: :cascade do |t|
    t.string "clientName", limit: 191
    t.string "color", limit: 191
    t.text "coordinates"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "description", limit: 191
    t.boolean "isActive", default: true, null: false
    t.float "latitude"
    t.float "longitude"
    t.string "name", limit: 191, null: false
    t.float "radius"
    t.string "type", default: "CIRCLE", null: false
    t.datetime "updatedAt", null: false
  end

  create_table "holidays", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "date", null: false
    t.string "description", limit: 191
    t.boolean "isOptional", default: false, null: false
    t.string "name", limit: 191, null: false
    t.string "type", limit: 191, null: false
    t.datetime "updatedAt", null: false
  end

  create_table "import_clients", id: :string, force: :cascade do |t|
    t.string "code", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.boolean "isActive", default: true, null: false
    t.text "metadata"
    t.string "name", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["code"], name: "import_clients_code_key", unique: true
  end

  create_table "import_jobs", id: :string, force: :cascade do |t|
    t.string "clientId", limit: 191, null: false
    t.datetime "completedAt"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "createdBy", limit: 191, null: false
    t.text "detectedHeaders"
    t.integer "errorRows", default: 0, null: false
    t.text "errors"
    t.string "fileName", limit: 191, null: false
    t.integer "fileSize"
    t.string "originalName", limit: 191, null: false
    t.integer "processedRows", default: 0, null: false
    t.string "schemaId", limit: 191
    t.string "sheetName", limit: 191
    t.integer "skippedRows", default: 0, null: false
    t.datetime "startedAt"
    t.string "status", default: "PENDING", null: false
    t.integer "totalRows", default: 0, null: false
    t.integer "validRows", default: 0, null: false
    t.index ["clientId"], name: "import_jobs_clientId_idx"
    t.index ["schemaId"], name: "import_jobs_schemaId_fkey"
    t.index ["status"], name: "import_jobs_status_idx"
  end

  create_table "import_records", id: :string, force: :cascade do |t|
    t.string "clientId", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "data", null: false
    t.text "errors"
    t.string "jobId", limit: 191, null: false
    t.text "rawData", null: false
    t.integer "rowIndex", null: false
    t.string "status", default: "VALID", null: false
    t.index ["clientId", "status"], name: "import_records_clientId_status_idx"
    t.index ["clientId"], name: "import_records_clientId_idx"
    t.index ["jobId"], name: "import_records_jobId_idx"
  end

  create_table "import_schemas", id: :string, force: :cascade do |t|
    t.string "clientId", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "description", limit: 191
    t.text "detectedHeaders", null: false
    t.boolean "isActive", default: true, null: false
    t.text "mappings", null: false
    t.string "name", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.integer "version", default: 1, null: false
    t.index ["clientId"], name: "import_schemas_clientId_fkey"
  end

  create_table "invoices", id: :string, force: :cascade do |t|
    t.decimal "amount", precision: 14, scale: 2, null: false
    t.string "clientEmail", limit: 191
    t.string "clientName", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.datetime "dueDate", null: false
    t.string "invoiceNo", limit: 191, null: false
    t.text "items"
    t.text "notes"
    t.datetime "paidDate"
    t.string "status", default: "DRAFT", null: false
    t.decimal "tax", precision: 14, scale: 2
    t.decimal "totalAmount", precision: 14, scale: 2, null: false
    t.datetime "updatedAt", null: false
    t.index ["invoiceNo"], name: "invoices_invoiceNo_key", unique: true
  end

  create_table "job_applications", id: :string, force: :cascade do |t|
    t.string "aadharCard", limit: 191
    t.text "address", null: false
    t.string "alternateMobile", limit: 191
    t.string "appliedFor", limit: 191, null: false
    t.string "assignedToId", limit: 191
    t.string "certification", limit: 191
    t.string "contactNo", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.decimal "currentCtc", precision: 12, scale: 2
    t.string "cvFilePath", limit: 191
    t.datetime "dob", null: false
    t.string "educationBoard", limit: 191
    t.string "email", limit: 191, null: false
    t.decimal "expectedCtc", precision: 12, scale: 2
    t.datetime "expectedJoiningDate"
    t.text "experienceDetails"
    t.string "experienceType", limit: 191
    t.string "fathersName", limit: 191, null: false
    t.boolean "hasReference", default: false, null: false
    t.string "highestQualification", limit: 191, null: false
    t.string "maritalStatus", limit: 191
    t.string "marksObtained", limit: 191
    t.string "name", limit: 191, null: false
    t.text "notes"
    t.string "panCard", limit: 191
    t.string "referenceContact", limit: 191
    t.string "referenceEmail", limit: 191
    t.string "referenceName", limit: 191
    t.string "status", default: "NEW", null: false
    t.datetime "updatedAt", null: false
    t.decimal "yearsOfExperience", precision: 4, scale: 1
    t.index ["assignedToId"], name: "job_applications_assignedToId_fkey"
  end

  create_table "job_postings", id: :string, force: :cascade do |t|
    t.datetime "closingDate"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "department", limit: 191, null: false
    t.text "description"
    t.boolean "isActive", default: true, null: false
    t.string "location", limit: 191, null: false
    t.string "salaryRange", limit: 191
    t.string "title", limit: 191, null: false
    t.string "type", limit: 191, default: "Full-Time", null: false
    t.datetime "updatedAt", null: false
  end

  create_table "leave_balances", id: :string, force: :cascade do |t|
    t.integer "carried", default: 0, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.integer "credited", null: false
    t.string "employeeId", limit: 191, null: false
    t.string "leaveType", null: false
    t.integer "quarter", null: false
    t.datetime "updatedAt", null: false
    t.integer "used", default: 0, null: false
    t.integer "year", null: false
    t.index ["employeeId", "leaveType", "quarter", "year"], name: "leave_balances_employeeId_leaveType_quarter_year_key", unique: true
  end

  create_table "leave_policies", id: :string, force: :cascade do |t|
    t.string "allocationMode", limit: 191, default: "ANNUAL", null: false
    t.boolean "carryForward", default: false, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "description", limit: 191
    t.string "leaveType", null: false
    t.integer "maxCarry"
    t.string "name", limit: 191, null: false
    t.integer "quarterlyDays", default: 0, null: false
    t.integer "totalDays", null: false
    t.datetime "updatedAt", null: false
  end

  create_table "leave_requests", id: :string, force: :cascade do |t|
    t.datetime "approvedAt"
    t.string "approvedBy", limit: 191
    t.string "attachmentUrl", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "employeeId", limit: 191, null: false
    t.date "fromDate", null: false
    t.string "leaveType", null: false
    t.text "reason"
    t.string "rejectedReason", limit: 191
    t.string "status", default: "PENDING", null: false
    t.date "toDate", null: false
    t.integer "totalDays", null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "leave_requests_employeeId_fkey"
  end

  create_table "message_reactions", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "emoji", limit: 191, null: false
    t.string "messageId", limit: 191, null: false
    t.string "userId", limit: 191, null: false
    t.index ["messageId", "userId", "emoji"], name: "message_reactions_messageId_userId_emoji_key", unique: true
    t.index ["userId"], name: "message_reactions_userId_fkey"
  end

  create_table "notifications", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.boolean "isRead", default: false, null: false
    t.string "link", limit: 191
    t.text "message", null: false
    t.string "title", limit: 191, null: false
    t.string "type", limit: 191, null: false
    t.string "userId", limit: 191, null: false
    t.index ["userId"], name: "notifications_userId_fkey"
  end

  create_table "organizations", id: :string, force: :cascade do |t|
    t.text "address"
    t.string "city", limit: 191
    t.string "country", limit: 191, default: "India", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "industry", limit: 191
    t.string "logo", limit: 191
    t.string "name", limit: 191, null: false
    t.string "state", limit: 191
    t.string "timezone", limit: 191, default: "Asia/Kolkata", null: false
    t.datetime "updatedAt", null: false
    t.string "website", limit: 191
  end

  create_table "payroll", id: :string, force: :cascade do |t|
    t.decimal "allowances", precision: 12, scale: 2
    t.decimal "basicSalary", precision: 12, scale: 2, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.decimal "da", precision: 12, scale: 2
    t.string "employeeId", limit: 191, null: false
    t.decimal "esi", precision: 12, scale: 2
    t.decimal "grossSalary", precision: 12, scale: 2, null: false
    t.decimal "hra", precision: 12, scale: 2
    t.integer "month", null: false
    t.decimal "netSalary", precision: 12, scale: 2, null: false
    t.decimal "otherDeductions", precision: 12, scale: 2
    t.decimal "overtime", precision: 12, scale: 2
    t.datetime "paidAt"
    t.decimal "pf", precision: 12, scale: 2
    t.decimal "professionalTax", precision: 12, scale: 2
    t.string "status", default: "DRAFT", null: false
    t.decimal "tds", precision: 12, scale: 2
    t.decimal "totalDeductions", precision: 12, scale: 2, null: false
    t.datetime "updatedAt", null: false
    t.integer "year", null: false
    t.index ["employeeId", "month", "year"], name: "payroll_employeeId_month_year_key", unique: true
  end

  create_table "performance_reviews", id: :string, force: :cascade do |t|
    t.text "comments"
    t.datetime "completedAt"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "employeeId", limit: 191, null: false
    t.text "goals"
    t.text "improvements"
    t.string "period", limit: 191, null: false
    t.decimal "rating", precision: 2, scale: 1
    t.string "reviewerId", limit: 191, null: false
    t.string "status", limit: 191, default: "PENDING", null: false
    t.text "strengths"
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "performance_reviews_employeeId_fkey"
  end

  create_table "permission_change_logs", id: :string, force: :cascade do |t|
    t.string "action", limit: 191, null: false
    t.string "changedBy", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "details"
    t.string "permissionKey", limit: 191, null: false
    t.string "targetId", limit: 191, null: false
    t.string "targetType", limit: 191, null: false
    t.index ["targetType", "targetId"], name: "permission_change_logs_targetType_targetId_idx"
  end

  create_table "permissions", id: :string, force: :cascade do |t|
    t.string "action", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "description", limit: 191
    t.string "module", limit: 191, null: false
    t.string "scope", limit: 191, default: "self", null: false
    t.index ["module", "action", "scope"], name: "permissions_module_action_scope_key", unique: true
  end

  create_table "projects", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "departmentId", limit: 191
    t.text "description"
    t.string "name", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["departmentId"], name: "projects_departmentId_idx"
  end

  create_table "quarterly_goals", id: :string, force: :cascade do |t|
    t.string "achievementStatus", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.text "employeeComment"
    t.string "employeeId", limit: 191, null: false
    t.text "managerComment"
    t.string "period", limit: 191, null: false
    t.string "status", limit: 191, default: "DRAFT", null: false
    t.string "title", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["employeeId"], name: "quarterly_goals_employeeId_fkey"
  end

  create_table "role_permissions", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.boolean "granted", default: true, null: false
    t.string "permissionId", limit: 191, null: false
    t.string "roleId", limit: 191, null: false
    t.index ["permissionId"], name: "role_permissions_permissionId_fkey"
    t.index ["roleId", "permissionId"], name: "role_permissions_roleId_permissionId_key", unique: true
  end

  create_table "shift_schedules", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.date "date", null: false
    t.string "employeeId", limit: 191, null: false
    t.string "shiftId", limit: 191, null: false
    t.index ["employeeId", "date"], name: "shift_schedules_employeeId_date_key", unique: true
    t.index ["shiftId"], name: "shift_schedules_shiftId_fkey"
  end

  create_table "shifts", id: :string, force: :cascade do |t|
    t.integer "breakMinutes", default: 60, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "departmentId", limit: 191
    t.string "endTime", limit: 191, null: false
    t.boolean "isActive", default: true, null: false
    t.string "name", limit: 191, null: false
    t.string "startTime", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["departmentId"], name: "shifts_departmentId_fkey"
  end

  create_table "system_configs", id: :string, force: :cascade do |t|
    t.string "key", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.text "value", null: false
    t.index ["key"], name: "system_configs_key_key", unique: true
  end

  create_table "task_comments", id: :string, force: :cascade do |t|
    t.text "attachments"
    t.text "content", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "mentions"
    t.string "taskId", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.string "userId", limit: 191, null: false
    t.index ["taskId"], name: "task_comments_taskId_idx"
    t.index ["userId"], name: "task_comments_userId_idx"
  end

  create_table "task_history", id: :string, force: :cascade do |t|
    t.string "action", null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "newValue"
    t.text "oldValue"
    t.string "taskId", limit: 191, null: false
    t.string "userId", limit: 191, null: false
    t.index ["taskId"], name: "task_history_taskId_idx"
    t.index ["userId"], name: "task_history_userId_idx"
  end

  create_table "tasks", id: :string, force: :cascade do |t|
    t.string "assigneeId", limit: 191
    t.text "attachments"
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "departmentId", limit: 191
    t.text "description"
    t.datetime "dueDate"
    t.decimal "estimatedHours", precision: 5, scale: 2
    t.text "labels"
    t.string "priority", default: "MEDIUM", null: false
    t.string "projectId", limit: 191
    t.string "reporterId", limit: 191
    t.string "status", limit: 191, default: "To Do", null: false
    t.string "taskId", limit: 191, null: false
    t.string "title", limit: 191, null: false
    t.string "type", default: "TASK", null: false
    t.datetime "updatedAt", null: false
    t.index ["assigneeId"], name: "tasks_assigneeId_idx"
    t.index ["departmentId"], name: "tasks_departmentId_idx"
    t.index ["projectId"], name: "tasks_projectId_idx"
    t.index ["reporterId"], name: "tasks_reporterId_idx"
    t.index ["taskId"], name: "tasks_taskId_key", unique: true
  end

  create_table "tickets", id: :string, force: :cascade do |t|
    t.string "assigneeId", limit: 191
    t.string "campaignId", limit: 191
    t.string "category", limit: 191, null: false
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.text "description"
    t.string "priority", default: "MEDIUM", null: false
    t.datetime "resolvedAt"
    t.string "status", default: "OPEN", null: false
    t.string "subject", limit: 191, null: false
    t.string "ticketId", limit: 191, null: false
    t.datetime "updatedAt", null: false
    t.index ["campaignId"], name: "tickets_campaignId_fkey"
    t.index ["ticketId"], name: "tickets_ticketId_key", unique: true
  end

  create_table "user_permission_overrides", id: :string, force: :cascade do |t|
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.boolean "granted", null: false
    t.string "permissionId", limit: 191, null: false
    t.string "userId", limit: 191, null: false
    t.index ["permissionId"], name: "user_permission_overrides_permissionId_fkey"
    t.index ["userId", "permissionId"], name: "user_permission_overrides_userId_permissionId_key", unique: true
  end

  create_table "users", id: :string, force: :cascade do |t|
    t.string "avatar", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "customRoleId", limit: 191
    t.string "email", limit: 191, null: false
    t.string "firstName", limit: 191, null: false
    t.datetime "lastLoginAt"
    t.string "lastName", limit: 191, null: false
    t.datetime "lastSeen"
    t.string "password", limit: 191, null: false
    t.string "phone", limit: 191
    t.string "presenceStatus", limit: 191, default: "OFFLINE", null: false
    t.datetime "resetPasswordExpires"
    t.string "resetPasswordToken", limit: 191
    t.string "role", default: "EMPLOYEE", null: false
    t.string "status", default: "ACTIVE", null: false
    t.datetime "updatedAt", null: false
    t.index ["customRoleId"], name: "users_customRoleId_fkey"
    t.index ["email"], name: "users_email_key", unique: true
  end

  create_table "vendors", id: :string, force: :cascade do |t|
    t.text "address"
    t.string "category", limit: 191, null: false
    t.string "city", limit: 191
    t.string "contactName", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "email", limit: 191
    t.boolean "isActive", default: true, null: false
    t.string "name", limit: 191, null: false
    t.string "phone", limit: 191
    t.decimal "rating", precision: 2, scale: 1
    t.decimal "totalSpent", precision: 14, scale: 2
    t.datetime "updatedAt", null: false
  end

  create_table "work_locations", id: :string, force: :cascade do |t|
    t.text "address"
    t.string "city", limit: 191
    t.string "code", limit: 191
    t.datetime "createdAt", default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.string "name", limit: 191, null: false
    t.string "organizationId", limit: 191, null: false
    t.string "state", limit: 191
    t.datetime "updatedAt", null: false
    t.index ["code"], name: "work_locations_code_key", unique: true
    t.index ["organizationId"], name: "work_locations_organizationId_fkey"
  end

  add_foreign_key "_tasktaggedemployees", "employees", column: "A"
  add_foreign_key "_tasktaggedemployees", "tasks", column: "B"
  add_foreign_key "asset_assignments", "assets", column: "assetId"
  add_foreign_key "asset_assignments", "employees", column: "employeeId"
  add_foreign_key "attendance", "employees", column: "employeeId"
  add_foreign_key "attendance_devices", "branches", column: "branchId"
  add_foreign_key "attendance_logs", "attendance", column: "attendanceId"
  add_foreign_key "attendance_regularizations", "employees", column: "employeeId"
  add_foreign_key "audit_logs", "users", column: "userId"
  add_foreign_key "bpo_agents", "bpo_campaigns", column: "campaignId"
  add_foreign_key "branches", "organizations", column: "organizationId"
  add_foreign_key "call_logs", "bpo_agents", column: "agentId"
  add_foreign_key "call_logs", "bpo_campaigns", column: "campaignId"
  add_foreign_key "candidates", "job_postings", column: "jobPostingId"
  add_foreign_key "chat_members", "chats", column: "chatId"
  add_foreign_key "chat_members", "users", column: "userId"
  add_foreign_key "chat_messages", "chat_messages", column: "replyToId"
  add_foreign_key "chat_messages", "chats", column: "chatId"
  add_foreign_key "chat_messages", "users", column: "senderId"
  add_foreign_key "chats", "departments", column: "departmentId"
  add_foreign_key "chats", "projects", column: "projectId"
  add_foreign_key "client_contacts", "clients", column: "clientId"
  add_foreign_key "custom_roles", "custom_roles", column: "parentRoleId"
  add_foreign_key "departments", "organizations", column: "organizationId"
  add_foreign_key "employee_documents", "employees", column: "employeeId"
  add_foreign_key "employee_educations", "employees", column: "employeeId"
  add_foreign_key "employee_experiences", "employees", column: "employeeId"
  add_foreign_key "employee_trainings", "courses", column: "courseId"
  add_foreign_key "employee_trainings", "employees", column: "employeeId"
  add_foreign_key "employees", "branches", column: "branchId"
  add_foreign_key "employees", "departments", column: "departmentId"
  add_foreign_key "employees", "employees", column: "managerId"
  add_foreign_key "employees", "users", column: "userId"
  add_foreign_key "employees", "work_locations", column: "workLocationId"
  add_foreign_key "expenses", "employees", column: "employeeId"
  add_foreign_key "field_attendance", "employees", column: "employeeId"
  add_foreign_key "field_locations", "employees", column: "employeeId"
  add_foreign_key "field_visits", "employees", column: "employeeId"
  add_foreign_key "import_jobs", "import_clients", column: "clientId"
  add_foreign_key "import_jobs", "import_schemas", column: "schemaId"
  add_foreign_key "import_records", "import_clients", column: "clientId"
  add_foreign_key "import_records", "import_jobs", column: "jobId"
  add_foreign_key "import_schemas", "import_clients", column: "clientId"
  add_foreign_key "job_applications", "employees", column: "assignedToId"
  add_foreign_key "leave_balances", "employees", column: "employeeId"
  add_foreign_key "leave_requests", "employees", column: "employeeId"
  add_foreign_key "message_reactions", "chat_messages", column: "messageId"
  add_foreign_key "message_reactions", "users", column: "userId"
  add_foreign_key "notifications", "users", column: "userId"
  add_foreign_key "payroll", "employees", column: "employeeId"
  add_foreign_key "performance_reviews", "employees", column: "employeeId"
  add_foreign_key "projects", "departments", column: "departmentId"
  add_foreign_key "quarterly_goals", "employees", column: "employeeId"
  add_foreign_key "role_permissions", "custom_roles", column: "roleId"
  add_foreign_key "role_permissions", "permissions", column: "permissionId"
  add_foreign_key "shift_schedules", "employees", column: "employeeId"
  add_foreign_key "shift_schedules", "shifts", column: "shiftId"
  add_foreign_key "shifts", "departments", column: "departmentId"
  add_foreign_key "task_comments", "tasks", column: "taskId"
  add_foreign_key "task_comments", "users", column: "userId"
  add_foreign_key "task_history", "tasks", column: "taskId"
  add_foreign_key "task_history", "users", column: "userId"
  add_foreign_key "tasks", "departments", column: "departmentId"
  add_foreign_key "tasks", "employees", column: "assigneeId"
  add_foreign_key "tasks", "employees", column: "reporterId"
  add_foreign_key "tasks", "projects", column: "projectId"
  add_foreign_key "tickets", "bpo_campaigns", column: "campaignId"
  add_foreign_key "user_permission_overrides", "permissions", column: "permissionId"
  add_foreign_key "user_permission_overrides", "users", column: "userId"
  add_foreign_key "users", "custom_roles", column: "customRoleId"
  add_foreign_key "work_locations", "organizations", column: "organizationId"
end
