# BCA Backup generator

This project consists of a single script file to backup the database from the `Budget Control Application` app.

## Requirenments

- On your local machine, create a directory where you will be saving your backups to
- Change the `STORE` in the ***generate.sh*** script with your own directory
- Create a `.env` file inside your backup directory with the database credentials

```.env
DATABASE_URL=postgresql://<user>:<password>@<host>:<port>/<database>
```


## Restore

To restore the backup:

```sql
create database <db name>;
exit;
```

```bash
pg_restore --exit-on-error -h <remote host> -U <username> -d <db name> <backup file>
```
