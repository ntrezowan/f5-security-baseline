# F5 Security Baseline

- `bigip`: device hardening with Declarative Onboarding (ciphers, passwords, audit logs, management firewall)
- `as3`: HTTPS and mTLS apps with TLS 1.2/1.3, WAF, firewall rules, and remote logging
- `waf`: WAF policies for a web app and an API
- `irules`: security headers and client certificate identity
- `f5os`: rSeries hardening (ciphers, passwords, timeouts, allowed IPs, LDAP login, logging)
- `postman`: prod and nonprod environments, with AS3 VIPs grouped by partition. AS3 requests only dry-run until `dry_run` is set to `false`. Also uploads QKViews to iHealth and downloads the reports.
- `ansible`: playbooks for hardening, upgrades, backups, and new hardware

## Ansible playbooks

- `bigip-harden.yml` and `f5os-harden.yml`: apply the hardening files, one device at a time
- `bigip-upgrade.yml`: upgrades the standby unit. It checks HA state and config, saves an encrypted UCS, installs on the spare volume, reboots, and compares object counts. The old volume stays for rollback.
- `f5os-upgrade.yml`: upgrades one appliance. It checks alarms and tenants, saves a config backup, makes sure the rollback image is staged, installs, and checks health again.
- `f5os-tenant.yml`: creates a BIG-IP tenant on rSeries when moving to new hardware
- `bigip-apps.yml`: loads certificates and iRules, then deploys the AS3 files
- `backup.yml`: saves UCS, WAF policy, and F5OS backups off the box

For upgrades, run the playbook on the standby side, fail over, then run it on the other side.
