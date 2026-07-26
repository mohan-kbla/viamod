# Viamod HRMS - Rails 8 Project Documentation

This documentation provides a comprehensive overview of the rebuilt Viamod HRMS application, including system architecture, database design, local installation, production deployment guidelines, environment variables, folder structure, and module details.

---

## 1. System Architecture

The application is built using **Ruby on Rails 8** as a unified monolithic application, replacing the legacy Next.js (frontend) and NestJS (backend) service architecture.

```mermaid
graph TD
    Client[Web Browser / Client] -->|HTTPS Port 443| Nginx[Nginx Reverse Proxy]
    Nginx -->|Proxy Pass Port 5000| Puma[Puma Rails Web Server]
    Puma -->|Read/Write| MariaDB[(MariaDB / MySQL Database)]
    Puma -->|Enqueues Jobs| Redis[(Redis Server)]
    Sidekiq[Sidekiq Background Workers] -->|Pulls Jobs| Redis
    Sidekiq -->|Processes/Sends| Emails[SMTP Mail Server]
    Sidekiq -->|Updates| MariaDB
```

* **Web Server**: **Puma** serves the Rails application, handling requests concurrently via a configurable thread pool (default 3 threads).
* **Assets Pipeline**: **Propshaft** precompiles assets, serving them directly via Nginx static caching.
* **Background Workers**: **Sidekiq** runs asynchronous background workers (e.g. payroll calculations, payslip generation, and emails).
* **Caching & Queueing Store**: **Redis** holds the job queue for Sidekiq.
* **Database**: **MariaDB (MySQL)** stores all business records.

---

## 2. Database Documentation

The system uses **UUID v4 primary keys** for security and decentralized record generation across all tables.

### Core Tables & Mappings
* `users`: Stores core credentials, aliased Devise columns, roles (`SUPER_ADMIN`, `ADMIN`, `EMPLOYEE`), and statuses (`ACTIVE`, `INACTIVE`).
* `employees`: Stores profiles, designations, department links, dates of joining, and salary attributes.
* `attendance`: Records clock-in/out timestamps, coordinates, geofence compliance flags, and regularization requests.
* `payroll`: Holds calculated monthly salaries, HRA, DA, PF, ESI, TDS, professional tax, net payouts, and status locks.
* `tasks` & `task_comments`: Stores task states, deadlines, collaborators, and historical audit logs.
* `chats` & `chat_messages`: Supports direct, group, and announcement chat rooms via WebSockets.
* `bpo_campaigns`, `bpo_agents`, & `tickets`: Manages customer voice/non-voice SLA targets, assigned agents, and support ticket statuses.
* `import_clients`, `import_schemas`, `import_jobs`, & `import_records`: Manages Excel workbook mappings, spreadsheet cell validations, and inline correction logs.

---

## 3. Installation Guide (Local Setup)

### System Prerequisites
* **Ruby**: `3.4.x` (Recommended: `3.4.2` or `3.4.9`)
* **SQLite3**: For local development/test suites.
* **Node.js**: `20.x` or later (for asset compilation).

### Quickstart Setup
```bash
# Clone the repository and navigate to the directory
cd viamod-rails

# Install gem dependencies
bundle install

# Run database migrations locally
bin/rails db:migrate

# Seed development users and mock records
bin/rails db:seed

# Start the Rails Puma server locally on http://localhost:3000
bin/rails server
```

### Running the Test Suite
```bash
# Run unit and integration tests in parallel
bin/rails test
```

---

## 4. Deployment Guide (Production VPS)

### Server Requirements
* **OS**: Ubuntu 24.04 LTS or later.
* **Database**: MariaDB/MySQL server.
* **Memory**: Minimum 2GB RAM (Recommended: 4GB+).

### Step-by-Step Production Setup
1. **Compile Ruby 3.4.2**:
   ```bash
   wget https://cache.ruby-lang.org/pub/ruby/3.4/ruby-3.4.2.tar.gz
   tar -xzf ruby-3.4.2.tar.gz && cd ruby-3.4.2
   ./configure --disable-install-doc && make -j$(nproc) && sudo make install
   ```
2. **Synchronize Codebase**:
   Upload files to `/var/www/viamod-hrms-rails/`.
3. **Configure Environment Variables**:
   Setup the `.env` file in the application root directory.
4. **Mark Existing Migrations as Run (Safety Check)**:
   Run the migration seeder from the Rails runner to initialize `schema_migrations` without altering existing tables:
   ```bash
   RAILS_ENV=production bin/rails r 'conn = ActiveRecord::Base.connection; conn.execute("CREATE TABLE IF NOT EXISTS schema_migrations (version varchar(255) NOT NULL PRIMARY KEY)"); (0..67).each { |i| version = sprintf("20260725%06d", i * 100); conn.execute("INSERT IGNORE INTO schema_migrations (version) VALUES (\x27#{version}\x27)") }'
   ```
5. **Compile Assets**:
   ```bash
   RAILS_ENV=production bin/rails assets:precompile
   ```

### Systemd Configuration
Puma and Sidekiq run under systemd. Copy service profiles to `/etc/systemd/system/` and run:
```bash
sudo systemctl daemon-reload
sudo systemctl enable viamod-rails viamod-sidekiq
sudo systemctl start viamod-rails viamod-sidekiq
```

---

## 5. Environment Variables

Create a `.env` file in the root of the project with the following structure:

| Variable | Description | Example / Default |
|---|---|---|
| `RAILS_ENV` | Target Rails environment | `production` |
| `DATABASE_HOST` | MariaDB / MySQL host IP/domain | `localhost` |
| `DATABASE_USER` | MySQL database user name | `viamod` |
| `DATABASE_PASSWORD`| MySQL database user password | `Viamod2024Secure` |
| `DATABASE_NAME` | MySQL target database | `viamod_hrm` |
| `SECRET_KEY_BASE` | Secure session sign key | *Random Hex String* |
| `PORT` | Listening port for Puma server | `5000` |
| `REDIS_URL` | Cache and Sidekiq Redis connection | `redis://localhost:6379/1` |

---

## 6. Folder Structure

```
viamod-rails/
├── app/
│   ├── channels/          # Action Cable WebSocket Channels
│   ├── controllers/       # Application Controllers & Policy Enforcements
│   ├── mailers/           # Payslip and Notification mail templates
│   ├── models/            # ActiveRecord models with relations & callbacks
│   ├── policies/          # Pundit RBAC security policies
│   ├── services/          # Payroll calculation & attendance logs services
│   └── views/             # Premium responsive HTML.ERB layouts & partials
├── config/
│   ├── environments/      # Production/Development configurations
│   ├── database.yml       # DB adapters configuration
│   └── routes.rb          # Resource routes and endpoint map
├── db/
│   ├── migrate/           # Database migration files
│   └── schema.rb          # DB schema representation
├── test/
│   ├── controllers/       # Integration controller test cases
│   └── test_helper.rb     # Core test configuration and helpers
└── Gemfile                # Application Gem dependencies list
```

---

## 7. Module Documentation

1. **Authentication & RBAC**: Managed by Devise + Pundit. Handled using explicit role-based access checks (`SUPER_ADMIN`, `ADMIN`, `EMPLOYEE`).
2. **Organization & Directories**: Tracks company structures, branches, and full employee profiles including documents, assets, and educations.
3. **Time & Attendance**: Geofencing check-in/out log metrics and regularization approvals.
4. **Leaves & Allocations**: Evaluates quarterly leaves entitlement, balance deductions, and rollbacks.
5. **Payroll & Payslips**: Computes HRA, DA, PF, ESI, and Net values, locked on approval. Sidekiq handles asynchronous payslip generation and emailing.
6. **Task Management**: Sequential task flows, tagged collaborators, and historical change logs.
7. **Performance Reviews**: Supports quarterly KRA drafting, goal updates, self-reviews, and manager approvals.
8. **Recruitment Engine**: Candidate profile workflows, stage transitions, resume intake, and AI scoring metrics.
9. **Real-time Chat**: Slack-like channels, announcements, and direct messaging via WebSockets (Action Cable).
10. **Excel Import Engine**: Roo-powered spreadsheet intake schemas, validating datatypes and supporting cell corrections inline.
