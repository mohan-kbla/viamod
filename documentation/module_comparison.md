# Rebuilt Rails 8 vs. Live Next.js/NestJS Functionality Comparison

This document compares the functionalities, modules, and routes of the newly rebuilt Ruby on Rails 8 application at `/home/development/Project` with the live Next.js/NestJS HRMS application at `https://viamod.tech/dashboard`.

---

## 1. Route & Controller Mapping Comparison

Every route and user interaction on `https://viamod.tech/dashboard` has been mapped to dynamic controller actions and views in the Rails 8 application.

| NestJS / Next.js Route | Rails 8 Path | Controller & View File | Dynamic Functionality Rebuilt |
|---|---|---|---|
| `/dashboard` | `root_path` (`/`) | [DashboardController](file:///home/development/Project/app/controllers/dashboard_controller.rb) | Computes dynamic counts of employees, active campaigns, pending leaves, and active task compliance charts. |
| `/dashboard/chat` | `chats_path` (`/chats`) | [ChatsController](file:///home/development/Project/app/controllers/chats_controller.rb) | Real-time chat messaging using **Action Cable WebSockets** supporting direct messages, group chat rooms, and announcement channels. |
| `/dashboard/tasks` | `tasks_path` (`/tasks`) | [TasksController](file:///home/development/Project/app/controllers/tasks_controller.rb) | Task boards listing state columns (`todo`, `in_progress`, `review`, `completed`), deadline warnings, comments log, and assignees. |
| `/dashboard/hrm/employees` | `employees_path` | [EmployeesController](file:///home/development/Project/app/controllers/employees_controller.rb) | Full Employee Master containing personal profiles, document uploads, education tabs, past experiences, and equipment assets. |
| `/dashboard/hrm/attendance` | `attendances_path` | [AttendancesController](file:///home/development/Project/app/controllers/attendances_controller.rb) | Clock-in/out post actions including real-time coordinates geofencing radius validation, work-hour metrics, and regularization requests. |
| `/dashboard/hrm/leaves` | `leave_requests_path` | [LeaveRequestsController](file:///home/development/Project/app/controllers/leave_requests_controller.rb) | Leaves intake form, entitlement balance deduction trackers, rollback logic, and multi-tier approval chains. |
| `/dashboard/hrm/payroll` | `payrolls_path` | [PayrollsController](file:///home/development/Project/app/controllers/payrolls_controller.rb) | Dynamic computation of Net Salary, Basic, HRA, DA, PF, ESI, and Tax Deductions. Async PDF payslip compilation & email dispatch via Sidekiq. |
| `/dashboard/hrm/recruitment`| `candidates_path` | [CandidatesController](file:///home/development/Project/app/controllers/candidates_controller.rb) | Candidate profile workflows, stage transitions (`Applied`, `Interview`, `Hired`), and resume file attachments. |
| `/dashboard/bpo/campaigns` | `bpo_campaigns_path` | [BpoCampaignsController](file:///home/development/Project/app/controllers/bpo_campaigns_controller.rb) | SLA resolution rates tracker, call metrics dashboard, quality scoring, agent allocation, and ticket queues. |
| `/dashboard/bpo/import` | `import_clients_path` | [ImportClientsController](file:///home/development/Project/app/controllers/import_clients_controller.rb) | Excel file import engine leveraging `roo`. Captures invalid lines in `ImportRecord` buffers, prompting dynamic inline cell-by-cell fixes. |

---

## 2. Dynamic Feature & Security Comparison

### 1. Role-Based Access Control (RBAC)
* **Live App**: Restricts options on the sidebar and APIs using NestJS guards and role metadata.
* **Rails Rebuild**: Managed by **Pundit** in `app/policies/`. If a user with role `EMPLOYEE` tries to view `/payrolls` or `/clients`, Pundit triggers a `Pundit::NotAuthorizedError` and redirects with an authorization warning.

### 2. Real-Time Chat & Handshakes
* **Live App**: Uses Socket.io connecting to NestJS Gateway.
* **Rails Rebuild**: Leverages **Action Cable** and **Turbo Streams**. Whenever a message is created, Rails broadcasts a markup patch via WebSockets, rendering new messages instantly without browser reloads.

### 3. Asynchronous Task Processing
* **Live App**: Processes background crons and queues inside NestJS scheduler modules.
* **Rails Rebuild**: Unified into **Sidekiq** running against Redis. Sidekiq queues tasks like payroll calculation runs, candidate scores evaluation, and notification alerts.

---

## 3. Database Schema Integrity

The SQLite schema locally at `/home/development/Project/db/schema.rb` and the production MariaDB database schemas are **identical**:
* Uses **UUID v4 primary keys** matching NestJS's UUID string configuration.
* Preserves column names exactly, allowing the NestJS Prisma mappings to run on top of the same database tables without conflicts.
* Avoids naming collisions (e.g., custom accessors `job_errors` and `record_errors` are defined on the models to bypass ActiveRecord's reserved `errors` method).
