CREATE DATABASE ChatBox
			  ON  PRIMARY 
						( NAME = ChatBox , 
						  FILENAME = 'E:\SQL Project\ChatBox_Primary.mdf' , 
						  SIZE = 102400KB , 
						  FILEGROWTH = 131072KB ), 
				
			 FILEGROUP Data
						( NAME = ChatBox_Data, 
						  FILENAME = 'E:\SQL Project\ChatBox_Data.ndf' , 
						  SIZE = 102400KB , 
						  FILEGROWTH = 131072KB ), 
			 FILEGROUP Data_Index 
						( NAME =  ChatBox_Index, 
						  FILENAME = 'E:\SQL Project\ChatBox_Index.ndf' , 
						  SIZE = 102400KB , 
						  FILEGROWTH = 131072KB )
		
			 LOG ON 
						( NAME = ChatBox_log, 
						  FILENAME = 'E:\SQL Project\ChatBox_log.ldf' , 
						  SIZE = 1048576KB , 
						  FILEGROWTH = 1048576KB )

			 COLLATE Latin1_General_100_CI_AI_SC_UTF8
GO
USE ChatBox
GO
CREATE TABLE users(
	userID INT IDENTITY PRIMARY KEY,
	userName VARCHAR(30) NOT NULL,
	Phone CHAR(11) UNIQUE NOT NULL,
	email VARCHAR(30) UNIQUE,
	created_date DATETIME NOT NULL DEFAULT GETDATE())
ON [PRIMARY]
CREATE TABLE conversations(
	conID INT IDENTITY PRIMARY KEY,
	conType VARCHAR(10) NOT NULL
            CHECK (conType IN ('direct','group')),
	created_date DATETIME NOT NULL DEFAULT GETDATE(),
	created_by INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	title VARCHAR(20))
ON [PRIMARY]
CREATE TABLE members(
	conID INT NOT NULL FOREIGN KEY REFERENCES conversations(conID),
	userID INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	CONSTRAINT PK_member PRIMARY KEY(conID,userID),
	roles VARCHAR(10)  NOT NULL DEFAULT 'member'
		CHECK (roles IN ('member','admin')),
	when_joined DATETIME NOT NULL DEFAULT GETDATE(),
	when_left DATETIME)
ON [PRIMARY]
CREATE TABLE messagess(
	messageID INT IDENTITY PRIMARY KEY,
	conID INT NOT NULL FOREIGN KEY REFERENCES conversations(conID),
	senderID INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	texts VARCHAR(MAX),
	replyID INT FOREIGN KEY REFERENCES messagess(messageID),
	forwardID INT FOREIGN KEY REFERENCES messagess(messageID),
	created_date DATETIME NOT NULL DEFAULT GETDATE())
ON [DATA]
CREATE TABLE files(
	fileID INT IDENTITY PRIMARY KEY,
	fileNames VARCHAR(20) NOT NULL,
	file_size BIGINT,
	uploaderID INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	uploaded_date DATETIME NOT NULL DEFAULT GETDATE())
ON [PRIMARY]
CREATE TABLE messageFile(
	messageID INT NOT NULL FOREIGN KEY REFERENCES messagess(messageID),
	fileID INT NOT NULL FOREIGN KEY REFERENCES files(fileID)
	CONSTRAINT PK_messageFile PRIMARY KEY(messageID,fileID))
ON [DATA]
CREATE TABLE MStatus(
	messageID INT NOT NULL FOREIGN KEY REFERENCES messagess(messageID),
	userID INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	CONSTRAINT PK_status PRIMARY KEY(messageID,userID),
	when_delivered DATETIME,
	when_read DATETIME,
	statuss VARCHAR(10) NOT NULL DEFAULT 'delivered'
            CHECK (statuss IN ('delivered','read')))
ON [DATA]
CREATE TABLE MReaction(
	messageID INT NOT NULL FOREIGN KEY REFERENCES messagess(messageID),
	userID INT NOT NULL FOREIGN KEY REFERENCES users(userID),
	CONSTRAINT PK_reaction PRIMARY KEY(messageID,userID),
	when_sent DATETIME NOT NULL DEFAULT GETDATE())
ON [DATA]
ALTER TABLE messagess
ADD is_deleted BIT NOT NULL DEFAULT 0
ALTER TABLE users
ADD CONSTRAINT ch_phone CHECK (LEN(Phone)=11)