# Practical Guide: PostgreSQL on Amazon Linux 2023

## 1. Prepare Linux
Run in the MobaXterm SSH terminal:
```bash
cat /etc/os-release
hostname
hostnamectl
hostname -I
ip addr
lscpu
free -h
df -h
lsblk
sudo dnf update -y
```

## 2. Install PostgreSQL 17
```bash
sudo dnf list 'postgresql17*'
sudo dnf install -y postgresql17 postgresql17-server
psql --version
```

## 3. Initialize and start
Initialize only once on a new, empty cluster. Do not repeat on an existing database cluster.
```bash
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
sudo systemctl status postgresql
ps -ef | grep '[p]ostgres'
sudo systemctl is-enabled postgresql
```

## 4. Verify with psql
```bash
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

## 5. Configuration files
```bash
sudo -iu postgres psql -c "SHOW config_file;"
sudo -iu postgres psql -c "SHOW hba_file;"
sudo -iu postgres psql -c "SHOW ident_file;"
```
- **postgresql.conf:** main server settings such as port, memory and connection limits.
- **pg_hba.conf:** client authentication rules.
- **pg_ident.conf:** maps operating-system usernames to PostgreSQL usernames for supported authentication methods.

## 6. Screenshot checklist
- AWS EC2 instance details (hide account-sensitive information).
- Successful MobaXterm SSH connection (hide sensitive details).
- OS, hostname, IP, CPU, RAM and disk outputs.
- PostgreSQL package installation and psql version.
- PostgreSQL service active/running and process list.
- psql SELECT version(), \l, \du and \conninfo outputs.
- SHOW config_file, SHOW hba_file and SHOW ident_file outputs.

## 7. Security and publishing
Allow inbound SSH TCP 22 from your IP only. Keep PostgreSQL 5432 closed to the public internet for this local-only practical. Never upload passwords, .pem keys or AWS credentials. Use GitHub as the main portfolio repository. Store Word/ZIP files in a cloud drive. Colab and Kaggle are notebook/learning environments, not EC2 hosting platforms.
