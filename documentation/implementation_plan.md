# Implementation Plan - Phase 10: Production Deployment

This plan outlines the architecture, step-by-step procedure, and verification methods for deploying the rebuilt Rails 8 HRMS application to the production VPS (`148.230.67.194`) and routing all traffic (`viamod.tech` / `api.viamod.tech`) to it.

---

## User Review Required

> [!IMPORTANT]
> The production database `viamod_hrm` is running live on MariaDB. We will perform the deployment by running `rails db:migrate` directly against it. This is safe because Rails migrations only ADD the new tables (`chats`, `notifications`, `import_schemas`, `import_jobs`, `import_records`, `bpo_campaigns`, `bpo_agents`, `tickets`, `chat_messages`, `chat_members`) and do not modify or delete existing columns.

> [!WARNING]
> During the final proxy routing switchover in Nginx, the old Next.js/NestJS application services will be stopped and replaced by the Rails 8 Puma server. We will configure systemd services for Puma and Sidekiq to ensure high availability and auto-start on server boot.

---

## Proposed Changes

We will execute the deployment incrementally through the following steps:

### 1. VPS Host Setup & Ruby Installation
We will SSH into the VPS and install system dependencies, then compile and configure Ruby 3.4.x and Bundler:
```bash
# Install Ruby build dependencies
apt-get update
apt-get install -y build-essential libssl-dev libyaml-dev libreadline-dev zlib1g-dev libffi-dev libgmp-dev rustc

# Install rbenv and ruby-build or compile Ruby 3.4.2 / 3.4.9 from source
# Install Node.js for Rails assets precompilation
```

### 2. Codebase Sync & Production Configuration
* Clone or synchronize the Rails application files to `/var/www/viamod-hrms-rails` on the VPS.
* Create a production `.env` file containing:
  ```env
  RAILS_ENV=production
  DATABASE_HOST=localhost
  DATABASE_USER=viamod
  DATABASE_PASSWORD=Viamod2024Secure
  DATABASE_NAME=viamod_hrm
  SECRET_KEY_BASE=YOUR_PRODUCTION_SECRET_KEY
  ```

### 3. Dependencies, Database Migrations, and Assets
Run the build pipeline on the VPS:
```bash
bundle config set --local deployment 'true'
bundle config set --local without 'development test'
bundle install

# Run database migrations to add the new Phase 8 & 9 tables
rails db:migrate RAILS_ENV=production

# Compile static assets
rails assets:precompile RAILS_ENV=production
```

### 4. Systemd Service Profiles
We will write two systemd service profiles to run the application server (Puma) and background workers (Sidekiq) as background processes.

#### Puma Application Server Service (`/etc/systemd/system/viamod-rails.service`):
```ini
[Unit]
Description=Viamod Rails 8 Application Server
After=network.target mariadb.service

[Service]
Type=simple
User=root
WorkingDirectory=/var/www/viamod-hrms-rails
ExecStart=/usr/local/bin/bundle exec puma -C config/puma.rb -e production
Restart=always
Environment=PORT=5000

[Install]
WantedBy=multi-user.target
```

#### Sidekiq Background Workers Service (`/etc/systemd/system/viamod-sidekiq.service`):
```ini
[Unit]
Description=Viamod Sidekiq Workers
After=network.target mariadb.service

[Service]
Type=simple
User=root
WorkingDirectory=/var/www/viamod-hrms-rails
ExecStart=/usr/local/bin/bundle exec sidekiq -e production
Restart=always

[Install]
WantedBy=multi-user.target
```

### 5. Nginx Proxy Configuration Routing Switchover
We will modify the Nginx server block configs on the VPS to point `viamod.tech` and `api.viamod.tech` to our unified Rails app running on port `5000`:
* Proxy `https://viamod.tech` requests directly to `http://127.0.0.1:5000`.
* Proxy `https://api.viamod.tech` requests directly to `http://127.0.0.1:5000` (so any historical legacy API client requests continue to resolve to the same app base).
* Keep SSL Let's Encrypt certificates intact.
* Stop old Next.js/NestJS services in PM2.

---

## Verification Plan

### Automated Verification
* Run production configuration checks via `bin/rails db:migrate:status` on the VPS.
* Verify puma and sidekiq status using `systemctl status viamod-rails` and `systemctl status viamod-sidekiq`.

### Manual Verification
1. Access the web browser at `https://viamod.tech/` and verify that the Rails login page renders and logs in successfully using existing employee accounts.
2. Navigate through dashboard modules, chat channels, recruitment pipelines, and payroll grids to confirm correct data retrieval.
3. Test uploading an Excel file to the import engine and check correct database row validation.
