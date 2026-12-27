# F5 Security Baseline

- `bigip`: device hardening with Declarative Onboarding (ciphers, passwords, audit logs, management firewall)
- `as3`: HTTPS and mTLS apps with TLS 1.2/1.3, WAF, firewall rules, and remote logging
- `waf`: WAF policies for a web app and an API
- `irules`: security headers and client certificate identity
- `f5os`: rSeries hardening (ciphers, passwords, timeouts, allowed IPs, LDAP login, logging)
- `postman`: collections for AS3, F5OS, and the iHealth API, with prod and nonprod environments
- `ansible`: playbooks for hardening, upgrades, backups, and new hardware

## Postman collections

- `bigip.postman_collection.json`: AS3 VIPs grouped by partition, and device hardening. AS3 requests only dry-run until `dry_run` is set to `false`.
- `f5os.postman_collection.json`: F5OS health checks and hardening
- `ihealth.postman_collection.json`: iHealth API. Uploads, lists, and deletes QKViews, and downloads the diagnostics report as PDF, CSV, or XML.
- `prod.example` and `nonprod.example`: environments with the F5 hosts, VIPs, and pool members

## Ansible playbooks

- `bigip-harden.yml` and `f5os-harden.yml`: apply the hardening files, one device at a time
- `bigip-logging.yml`: sends system, audit, firewall, and WAF logs over TLS. Run it before `bigip-apps.yml` or the AS3 requests in Postman.
- `bigip-upgrade.yml`: upgrades the standby unit. It checks HA state and config, saves an encrypted UCS, installs on the spare volume, reboots, and compares object counts. The old volume stays for rollback.
- `f5os-upgrade.yml`: upgrades one appliance. It checks alarms and tenants, saves a config backup, makes sure the rollback image is staged, installs, and checks health again.
- `f5os-tenant.yml`: creates a BIG-IP tenant on rSeries when moving to new hardware
- `bigip-apps.yml`: loads certificates and iRules, then deploys the AS3 files
- `backup.yml`: saves UCS, WAF policy, and F5OS backups off the box

For upgrades, run the playbook on the standby side, fail over, then run it on the other side.
