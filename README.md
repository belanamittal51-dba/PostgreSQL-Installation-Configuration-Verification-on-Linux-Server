# PostgreSQL Installation, Configuration & Verification on Linux Server

**Beginner-to-intermediate practical** using AWS EC2, Amazon Linux 2023, MobaXterm and PostgreSQL 17.

## Objectives
- Record Linux OS, hostname, IP, CPU, RAM and disk details.
- Install PostgreSQL 17 using Amazon Linux 2023 packages.
- Initialize a new cluster, enable/start PostgreSQL and verify its service/process.
- Use psql to inspect server version, databases, roles and connection details.
- Locate and explain postgresql.conf, pg_hba.conf and pg_ident.conf.

## Repository contents
- commands/task1-linux-checks.sh — read-only Linux inventory checks.
- commands/task2-5-postgresql-commands.txt — installation, service, psql and configuration commands.
- notebooks/PostgreSQL_Project_Overview.ipynb — notebook for Colab or Kaggle.
- docs/guide-content.md — practical guide and screenshot checklist.
- screenshots/evidence/README.md — instructions for adding your own evidence.
- Add the editable Word guide under docs/ and your own screenshots under screenshots/evidence/.

## Quick start (Amazon Linux 2023)
Run on your EC2 instance through MobaXterm:
```bash
cat /etc/os-release
hostname
hostname -I
lscpu
free -h
df -h
sudo dnf update -y
sudo dnf list 'postgresql17*'
sudo dnf install -y postgresql17 postgresql17-server
psql --version
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
sudo -iu postgres psql
```
Inside psql:
```sql
SELECT version();
\l
\du
\conninfo
\q
```
Configuration paths:
```bash
sudo -iu postgres psql -c "SHOW config_file;"
sudo -iu postgres psql -c "SHOW hba_file;"
sudo -iu postgres psql -c "SHOW ident_file;"
```

## Security
- Allow inbound SSH TCP 22 from My IP only.
- Never allow all inbound traffic from the internet.
- Keep PostgreSQL 5432 private for this local-server practical.
- Never commit .pem keys, passwords, AWS access keys, tokens or unredacted connection strings.
- Screenshots must be your own current lab output, not reference images.

## Evidence checklist
EC2 details; MobaXterm SSH session (hide sensitive details); Linux OS/hostname/IP/CPU/RAM/disk; PostgreSQL install/version; service status/processes; psql version/databases/roles/connection; configuration file paths.

**Important:** Run Linux commands on EC2 through MobaXterm. Colab and Kaggle are notebook/documentation environments; they do not host this EC2 PostgreSQL server.
