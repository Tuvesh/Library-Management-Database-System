# Library Management Database System
## MySQL Workbench setup, operating guide, commands, and troubleshooting

This guide records the MySQL environment setup and the commands used during this project. It is a learning reference for MySQL Workbench, SQL, macOS Terminal, and troubleshooting.

> **Security:** A MySQL root password appeared in an earlier setup screenshot. Treat it as compromised and change it to a new, strong, unique password. Never commit passwords, keys, local database files, or credential screenshots to GitHub.

## 1. Current environment

The latest Workbench screenshot shows `LibraryDB_Local` connected to `root@localhost:3306`, with MySQL Community Server 26.10.0.

Installation paths:

```text
/usr/local/mysql
/usr/local/mysql/bin/mysqld
/usr/local/mysql/bin/mysql
/usr/local/mysql/data
/usr/local/mysql/data/mysqld.local.err
/Library/LaunchDaemons/com.oracle.oss.mysql.mysqld.plist
```

## 2. Workbench basics

- **Connection header:** Displays account, host, port, and connection state. Confirm it says `Connected`.
- **SCHEMAS panel:** Lists databases visible to the account. A schema is MySQL's term for a database.
- **SQL Editor:** The central area where SQL statements are written.
- **Run (lightning icon):** Executes the current statement or selection.
- **Output panel:** Shows success messages and errors.
- **Result Grid:** Displays rows returned by `SELECT` queries.

On macOS, Workbench supports `Command + Return` to execute the statement under the cursor and `Command + Shift + Return` to execute statements/selection. The Run button is also available. Save scripts with `Command + S` or File > Save Script.

Suggested script names:

```text
01_create_database.sql
02_create_books_table.sql
03_create_users_table.sql
04_create_transactions_table.sql
05_insert_sample_data.sql
06_library_queries.sql
```

Built-in schemas seen in Workbench: `information_schema`, `performance_schema`, and `sys`. Do not modify or delete these for this project.

## 3. Create and select the project database

Run each statement in Workbench:

```sql
CREATE DATABASE IF NOT EXISTS library_management_system;
SHOW DATABASES;
USE library_management_system;
SELECT DATABASE();
```

- `CREATE DATABASE` creates the database.
- `IF NOT EXISTS` avoids an error if it already exists.
- `SHOW DATABASES` lists databases visible to the account.
- `USE` selects the default database for the current session.
- `SELECT DATABASE()` shows the selected database (or `NULL` if none is selected).

The expected `SELECT DATABASE()` result is `library_management_system`.

Useful SQL inspection commands:

```sql
SELECT VERSION();
SELECT CURRENT_USER();
SHOW TABLES;
DESCRIBE table_name;
SHOW CREATE TABLE table_name;
SELECT * FROM table_name LIMIT 10;
```

Replace `table_name` with an actual table name. Do not run `DROP DATABASE` as an experiment; it deletes the database and its tables.

## 4. Terminal commands used during setup

These are macOS shell commands. Run them in Terminal, not in Workbench's SQL Editor.

### Installation checks

```bash
ls -ld /usr/local/mysql
/usr/local/mysql/bin/mysqld --version
ls -l /usr/local/mysql/bin/mysqld
ls -l /usr/local/mysql/bin/mysql
ls -l /usr/local/mysql/support-files/mysql.server
ls -l /Library/LaunchDaemons/com.oracle.oss.mysql.mysqld.plist
sudo plutil -p /Library/LaunchDaemons/com.oracle.oss.mysql.mysqld.plist
```

These inspect the installation link, server binary/version, command-line client, startup script, and macOS LaunchDaemon configuration.

### Process and port checks

```bash
pgrep -fl mysqld
ps aux | grep '[m]ysqld'
ps -ww -p PID -o pid,ppid,user,command
sudo lsof -nP -iTCP:3306 -sTCP:LISTEN
```

- `pgrep -fl mysqld` lists MySQL server processes.
- `ps aux | grep '[m]ysqld'` is an alternative process check; the bracket pattern avoids matching the grep command itself.
- Replace `PID` with a current process ID to inspect that process.
- `lsof ...3306...LISTEN` shows which process listens on TCP port 3306.
- No output from process/port checks means no matching process/listener was found at that moment.

### Log and data-file inspection

```bash
sudo tail -50 /usr/local/mysql/data/mysqld.local.err
sudo tail -20 /usr/local/mysql/data/mysqld.local.err
sudo grep -n -E 'init-file|init_file|ERROR' /usr/local/mysql/data/mysqld.local.err | tail -20
sudo grep -i "temporary password" /usr/local/mysql/data/mysqld.local.err
ls -ld /usr/local/mysql/data
ls -ldeO /usr/local/mysql/data
sudo lsof /usr/local/mysql/data/ibdata1
ls -leO /usr/local/mysql/data/ibdata1
```

- `tail` shows the latest server log messages.
- `grep` searches matching log entries. A temporary password, if displayed, is secret and must not be shared.
- `ls -ld` and `ls -ldeO` inspect directory permissions, ownership, ACLs, and flags.
- `lsof` checks whether a process has the InnoDB `ibdata1` file open.

Never delete `ibdata1`, manually move data-directory files, or recursively change data-directory ownership/permissions as a shortcut.

### MySQL command-line client

```bash
/usr/local/mysql/bin/mysql -u root -p
/usr/local/mysql/bin/mysql --no-defaults -u root -p
```

The first connects as root and prompts for the MySQL password. The second ignores client option files, which is useful for diagnosing unexpected client configuration. On success, the prompt becomes `mysql>`.

At the `mysql>` prompt, enter SQL, for example:

```sql
SELECT VERSION();
```

Exit with:

```sql
exit;
```

### macOS administrator checks and service commands

```bash
sudo -v
id -Gn
sudo launchctl load -F /Library/LaunchDaemons/com.oracle.oss.mysql.mysqld.plist
sudo launchctl unload -F /Library/LaunchDaemons/com.oracle.oss.mysql.mysqld.plist
sudo kill -TERM PID
```

- `sudo -v` verifies/refreshes sudo authentication.
- `id -Gn` lists the current Mac account's groups; `admin` indicates administrator-group membership.
- `launchctl load` and `unload` load/unload the configured MySQL LaunchDaemon. Check processes first; do not start another server against the same data directory.
- `kill -TERM PID` requests graceful shutdown of a specific current process. Verify the PID immediately before using it. Avoid stale PIDs and avoid `kill -9` unless specifically advised by an administrator.

**Password distinction:** `sudo` requests the Mac administrator/login password. `mysql -u root -p` requests the MySQL root password. Terminal shows no characters while typing passwords; this is normal.

## 5. Password recovery commands used during setup

This is a historical record, not routine workflow. Use recovery procedures only when required. Keep the server local and restore normal authentication promptly.

### Temporary init file

The temporary path used was `/tmp/mysql-init.txt`. The intended SQL syntax was:

```sql
ALTER USER 'root'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_NEW_PRIVATE_PASSWORD';
```

Both `root` and `localhost` must be in single quotes. A prior attempt used a mismatched double quote before `localhost`, causing an `End of file ... while inside a double quote string` error.

Edit with Nano:

```bash
sudo nano /tmp/mysql-init.txt
```

Nano keys: `Control + O` saves, `Enter` confirms the filename, and `Control + X` exits. Use Control, not Command.

Set the file owner and permissions:

```bash
sudo chown _mysql:_mysql /tmp/mysql-init.txt
sudo chmod 600 /tmp/mysql-init.txt
ls -l /tmp/mysql-init.txt
```

Expected permission prefix: `-rw-------`.

Display the SQL structure while redacting the password:

```bash
sudo sed -E "s/IDENTIFIED BY .*/IDENTIFIED BY '[REDACTED]';/" /tmp/mysql-init.txt
```

### Initialization-file startup command attempted

```bash
sudo /usr/local/mysql/bin/mysqld \
  --user=_mysql \
  --basedir=/usr/local/mysql \
  --datadir=/usr/local/mysql/data \
  --plugin-dir=/usr/local/mysql/lib/plugin \
  --log-error=/usr/local/mysql/data/mysqld.local.err \
  --pid-file=/usr/local/mysql/data/mysqld.local.pid \
  --init-file=/tmp/mysql-init.txt \
  --daemonize
```

Options: `--user` selects the service account; `--basedir` identifies installation; `--datadir` identifies existing databases; `--plugin-dir` identifies plugins; `--log-error` and `--pid-file` select log/PID paths; `--init-file` executes SQL during startup; `--daemonize` starts the server in the background.

Important: `ready for connections` proves server startup, not that the init-file SQL succeeded. Inspect errors and test normal authentication separately.

Remove the plaintext file after the initialization attempt has completed and its outcome is checked:

```bash
sudo rm -f /tmp/mysql-init.txt
```

### Alternative recovery mode attempted

```bash
sudo /usr/local/mysql/bin/mysqld \
  --user=_mysql \
  --basedir=/usr/local/mysql \
  --datadir=/usr/local/mysql/data \
  --plugin-dir=/usr/local/mysql/lib/plugin \
  --log-error=/usr/local/mysql/data/mysqld.local.err \
  --pid-file=/usr/local/mysql/data/mysqld.local.pid \
  --socket=/tmp/mysql.sock \
  --skip-grant-tables \
  --skip-networking \
  --daemonize
```

`--skip-grant-tables` temporarily disables normal privilege checking. `--skip-networking` disables TCP/IP networking. `--socket` selects the local Unix socket. This mode is security-sensitive: only use it briefly for controlled local recovery and never expose it to a network.

The socket connection used was:

```bash
/usr/local/mysql/bin/mysql --no-defaults --protocol=SOCKET --socket=/tmp/mysql.sock -u root
```

The following SQL was executed in that recovery session:

```sql
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_NEW_PRIVATE_PASSWORD';
SELECT CURRENT_USER();
```

`FLUSH PRIVILEGES` reloads privilege information; `ALTER USER` sets the account password. In the observed recovery session, `CURRENT_USER()` returned a special `skip-grants` identity, so it was not proof of normal root authentication. Exit with `exit;`.

After recovery, stop the recovery server, ensure only one MySQL server is using the data directory, start the normal service, and test normal login:

```bash
/usr/local/mysql/bin/mysql --no-defaults -u root -p
```

Successful normal login should show `mysql>`. Then run:

```sql
SELECT VERSION(), CURRENT_USER();
```

## 6. Errors encountered and what they mean

| Error / observation | Meaning in this setup | What to check |
|---|---|---|
| `zsh: command not found: brew` | Homebrew was not installed/on PATH. | Homebrew was not required for the official MySQL package. |
| `Can't connect ... localhost:3306 (61)` | No reachable server accepted TCP connections at that endpoint at that time. | Check process list and port listener. |
| `Access denied ... (1045)` | Server was reachable, but authentication failed. | Check MySQL password; it is not the Mac password. |
| `using password: NO` | Client sent no password. | The attempted account login was rejected without a password. |
| `sudo: 3 incorrect password attempts` | macOS rejected the password supplied to sudo. | Use Mac login/admin password; Terminal shows no typing characters. |
| `Permission denied` reading log | Current user lacked permission. | Use `sudo` to read the protected log. |
| `End of file ... while inside a double quote string` | Init-file SQL had mismatched quotation marks. | Use `'root'@'localhost'`. |
| `Unable to lock ./ibdata1 error: 35` | InnoDB could not acquire the system tablespace lock; multiple server processes were found during troubleshooting. | Check `pgrep` and `lsof`; never delete `ibdata1`. |
| Workbench `Disconnected` / TCP endpoint unavailable | Workbench could not reach the normal TCP listener. Recovery mode had `--skip-networking`. | Stop recovery mode and start one normal server. |
| `mysqld: ready for connections` | Server startup reached ready state. | It does not prove an init-file SQL statement succeeded. Test authentication separately. |
| `CURRENT_USER()` showed a `skip-grants` identity | Query ran in recovery context. | Not proof of normal `root@localhost` authentication. |

Two MySQL processes were found during setup, both pointed at the same data directory. Do not run two MySQL server instances against the same data directory. A LaunchDaemon may automatically restart a process; check the process list before manually starting another instance.

## 7. Recommended daily workflow

1. Open Workbench and double-click `LibraryDB_Local`.
2. Confirm that the connection header says `Connected`.
3. Open a SQL tab.
4. Select the project database with `USE library_management_system;` or choose it in the SCHEMAS panel.
5. Write a query, click Run, and inspect Output/Result Grid.
6. Save useful SQL scripts with descriptive names.

Do not share passwords, store credentials in SQL scripts, change ports without a reason, delete files in the MySQL data directory, or modify built-in schemas. Inspect rows with `SELECT` before `UPDATE` or `DELETE`, and use a precise `WHERE` clause. Use a separate limited-privilege account for an application rather than embedding root credentials in application code.

## 8. First project SQL script

Save the following as `sql/01_create_database.sql` and run it in Workbench:

```sql
CREATE DATABASE IF NOT EXISTS library_management_system;
SHOW DATABASES;
USE library_management_system;
SELECT DATABASE();
```

The final query should return `library_management_system`.

The next project task is to design `Books`, `LibraryUsers`, and `Transactions`, then learn primary keys, foreign keys, and relational design.

## 9. Official references

- [MySQL Workbench SQL Editor](https://dev.mysql.com/doc/workbench/en/wb-sql-editor.html)
- [MySQL Workbench SQL Query Toolbar](https://dev.mysql.com/doc/workbench/en/wb-sql-editor-toolbar.html)
- [MySQL Workbench Keyboard Shortcuts](https://dev.mysql.com/doc/workbench/en/wb-keys.html)
- [MySQL Reference: CREATE DATABASE](https://dev.mysql.com/doc/refman/8.4/en/create-database.html)
- [MySQL Reference: Creating and Using a Database](https://dev.mysql.com/doc/refman/8.4/en/database-use.html)
- [MySQL Reference: Assigning Account Passwords](https://dev.mysql.com/doc/refman/8.4/en/assigning-passwords.html)
- [MySQL Reference: Resetting the Root Password](https://dev.mysql.com/doc/refman/8.4/en/resetting-permissions.html)

---

*Prepared as a practical setup log and learning reference. No passwords or other secrets are included.*
