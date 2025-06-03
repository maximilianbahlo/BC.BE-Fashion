# Requirements 
- download and install sql-server-management-studio (SSMS) 
    - [download](https://learn.microsoft.com/de-de/ssms/download-sql-server-management-studio-ssms?view=sql-server-ver16)

- download and restore a database in your server. Guide for that is [here](https://learn.microsoft.com/en-us/sql/relational-databases/backup-restore/quickstart-backup-restore-database?view=sql-server-ver17&tabs=ssms#restore-a-backup) 
- if you have a bacpac file do [this](https://www.c-sharpcorner.com/article/how-to-import-or-restore-bacpac-file-from-ssms/)

- Your SQL User has do be active 
    1. Login and open your SQL Server in SSMS
    2. Open Security -> Logins
    3. Right click on your User (f.e. `sa`)
    4. Click on `Properties`
    5. Click on `Status`
    6. Ensure under Settings that `Permission to connect to database engine` is granted and `Login` is enabled
    7. Click `OK` to accept your changes. 

- Ensure your Password for your SQL User matches the password in your config and disable the password policy.   
    1. Login and open your SQL Server in SSMS
    2. Open Security -> Logins
    3. Right click on your User (f.e. `sa`)
    4. Click on `Properties`
    5. Click on `General`
    6. Disable `Enforce password policy` and confirm your password with the password written in your config (under `PARAMS_EXTERNAL_DB`)
    7. Click `OK` to accept your changes. 

- Ensure your SQL Server allows mixed Authentifiaction
    1. Right click on your Server
    2. Click on `Properties`
    3. Click on `Security`
    4. Under `Server authentification`select `SQL Server and Windows Authenfication mode`
    5. Click `OK` to accept your changes. 

- Your SQL network configuration has to activate TCP/IP and namend pipes
    1. Open `SQL Server Configuration Manager`
    2. Choose your SQL Instance or use the default
    3. click on protocols for your instance
    4. activate `TCP\IP`and `Named Pipes` (double click on each line and choose `Yes` to activate)
    5. Click `OK` to accept your changes. 

# How To
1. specify your 
    - database server (f.e.: "host.containerhelper.internal,1433")
    - database name (f.e.: "DB_NAME")
    - database instance (f.e.: "SQLEXPRESS")
    - database credential (f.e. user = sa && password = Nlsystem!1 )

2. go throw each step from 00 to 05.
