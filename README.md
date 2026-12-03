# ChatBoxDB
ChatBox Database Management System using SQL Server

## Overview
ChatBox is a relational database project designed for a messaging application. It was developed using Microsoft SQL Server and focuses on managing users, conversations, messages, file attachments, message statuses, and reactions.

## Technologies
- Microsoft SQL Server
- Transact-SQL (T-SQL)

## Database Architecture
The database uses multiple filegroups to organize its physical storage:

| Filegroup | Purpose |
|---|---|
| PRIMARY | Stores core database tables |
| Data | Stores message-related tables |
| Data_Index | Created for separate index storage |

The database also uses a dedicated transaction log file.

## Database Tables

| Table | Description |
|---|---|
| users | Stores user accounts and contact information. |
| conversations | Stores direct and group conversations. |
| members | Manages user membership and roles within conversations. |
| messagess | Stores messages, including reply and forward references. |
| files | Stores file attachment metadata. |
| messageFile | Connects messages to their attached files. |
| MStatus | Tracks message delivery and read status for users. |
| MReaction | Stores user reactions to messages. |

## Key Features
- Multiple database filegroups
- Primary and foreign key constraints
- Identity columns for automatic ID generation
- Unique constraints on phone numbers and email addresses
- Composite primary keys
- CHECK constraints for data validation
- Default values using GETDATE()
- Self-referencing foreign keys for message replies and forwards
- Message delivery and read tracking
- Support for direct and group conversations
- File attachment management

## Database File Organization

| File | Description |
|---|---|
| ChatBox_Primary.mdf | Primary database file |
| ChatBox_Data.ndf | Secondary data file |
| ChatBox_Index.ndf | Secondary data file assigned to Data_Index |
| ChatBox_log.ldf | Transaction log file |

## How to Run
1. Install and open Microsoft SQL Server.
2. Open SQL Server Management Studio (SSMS).
3. Review and update the physical file paths in the CREATE DATABASE statement according to your environment.
4. Execute the SQL script.
5. The ChatBox database and its tables will be created.

## Project Purpose
This project was developed for educational purposes to practice relational database design, SQL Server storage management, constraints, and database relationships.

## Author
Ayli Igderi
