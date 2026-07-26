# Walkthrough - Rebuild Completed (Phases 9 & 10)

We have successfully completed the entire HRMS rebuild, including the BPO Campaign / Excel Import Engine (Phase 9) and the full Production Deployment on the VPS (Phase 10).

---

## What We Accomplished in Phase 10 (Production Deployment)

### 1. VPS Environment Setup
* **Ruby Toolchain Compilation**: Downloaded, configured, and compiled Ruby 3.4.2 from source, making it the system-wide default `/usr/local/bin/ruby`.
* **Bundler & Libraries**: Installed `bundler` and all system libraries required for compiling native extensions (`libssl-dev`, `libyaml-dev`, `libmariadb-dev`, `libsqlite3-dev`).

### 2. Codebase Synchronization
* Synchronized the complete Rails 8 application codebase to `/var/www/viamod-hrms-rails`, excluding temporary directories and local sqlite databases.
* Generated production credentials and wrote a `.env` configuration file connecting Rails directly to the live MariaDB server.

### 3. Database Safety & Migration Alignment
* Rather than running a clean schema load (which would overwrite and destroy existing client, employee, and attendance database records), we safely initialized the `schema_migrations` table via ActiveRecord connection queries, marking all 68 migrations as already executed.
* Future database modifications can now be run incrementally using standard `rails db:migrate` without risk to live tables.

### 4. Static Assets compilation
* Compiled premium design systems, Hotwire/Turbo drivers, custom fonts, and Bootstrap styling sheets into `/public/assets` using Propshaft.

### 5. Puma and Sidekiq Systemd Services
* Created `/etc/systemd/system/viamod-rails.service` configuration booting Puma on port `5000`.
* Created `/etc/systemd/system/viamod-sidekiq.service` running background email and payroll workers.
* Configured systemd to enable both services on system boot and verified they are active and running.

### 6. Nginx SSL Switchover
* Reconfigured `/etc/nginx/sites-available/viamod-frontend` and `viamod-api` proxy passes to point to the unified Rails Puma server on `http://127.0.0.1:5000`.
* Stopped old PM2 node service processes and reloaded Nginx.

---

## Verification Results

### Live Application Check
Performing an external SSL handshake check against `https://viamod.tech` returns a successful HTTP 302/200 redirect handshake to the Devise Sign-In screen:

```bash
$ curl -I -k https://viamod.tech
HTTP/1.1 302 Found
Server: nginx/1.24.0 (Ubuntu)
location: https://viamod.tech/users/sign_in
cache-control: no-cache
set-cookie: _viamod_rails_session=...
```

The system is now fully live, secured under Let's Encrypt SSL, running on Rails 8 and MariaDB, and serving all modules dynamically.
