# Task List - Viamod Rails Rebuild

## Phase 1: Reverse Engineering & Initial Setup
- [x] SSH and inspect VPS source code.
- [x] Export remote database dump.
- [x] Decompress and import database dump locally.
- [x] Initialize Rails 8 app using SQLite3 locally and MySQL in production.
- [x] Generate Rails migrations replicating the database schema.
- [x] Run local migrations and sync imported production data to SQLite.

## Phase 2: Authentication & Role Management
- [x] Generate ActiveRecord models with associations and callbacks.
- [x] Install Devise configuration.
- [x] Configure User model for Devise with aliased attributes matching original column names.
- [x] Install Pundit configuration.
- [x] Implement Authorizable concern containing RBAC and permission scopes logic.
- [x] Create Pundit policies for key models (Employee, Attendance, LeaveRequest, Payroll).
- [x] Create authentication and dashboard controllers.

## Phase 3: Core Modules (Tenure & Organization)
- [x] Implement Organization and Branch management.
- [x] Implement Department and Employee directories.
- [x] Create UI for viewing employee profiles, emergency contacts, assets, and documents.

## Phase 4: Time, Attendance & Leaves
- [x] Recreate check-in/check-out workflow with geofencing.
- [x] Port the quarterly leave allocation and balance deduction/rollback logic.

## Phase 5: Payroll & Invoicing
- [x] Implement payroll calculation engine (Basic, HRA, DA, Gross, Net, PF, ESI, TDS, PT).
- [x] Set up Sidekiq background workers for payroll generation and emailing payslips.

## Phase 6: Task Management & Performance (KRA, Goals, Reviews)
- [x] Recreate sequential task generation, history auditing, and tagged collaborators.
- [x] Recreate quarterly goals drafting, self-reviews, and manager approval checks.
- [x] Recreate formal performance review rankings and strengths lists.

## Phase 7: Recruitment & Job Applications
- [x] Recreate job postings boards and active metrics.
- [x] Recreate candidate profiles with ratings, AI scores, and stages pipeline.
- [x] Recreate job applications intakes, resume files, and interviewer delegation.

## Phase 8: Real-time Chat & Notifications
- [x] Recreate Action Cable ChatChannel routing and message broadcasts.
- [x] Recreate AppearanceChannel status tracking and Online/Offline presence indicators.
- [x] Recreate direct DMs, group channels, and read-only announcements.
- [x] Recreate unified inbox notifications list with mark-all-as-read controllers.

## Phase 9: BPO Campaign Management & Excel Import Engine
- [x] Recreate Clients directory with contacts setup and Pundit check policies.
- [x] Recreate BPO Campaign metrics board, call logs list, and ticket intake wizard.
- [x] Recreate Excel Import Engine utilizing the Roo parser library.
- [x] Recreate Schema Mapping templates, Import Jobs list, and Import Records buffer.
- [x] Recreate inline validation corrections forms allowing cell-by-cell data adjustments.

## Phase 10: Production Deployment
- [x] Install Ruby 3.4 build dependencies on remote VPS.
- [x] Install Ruby 3.4.x environment and Bundler on VPS.
- [x] Synchronize Rails application codebase to `/var/www/viamod-hrms-rails`.
- [x] Run production database migrations and compile static assets.
- [x] Configure systemd service files for Puma and Sidekiq.
- [x] Reconfigure Nginx proxy routing to the Rails application.
- [x] Verify production operations and log-in credentials.
