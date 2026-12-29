
DROP DATABASE IF EXISTS TestingSystem;
CREATE DATABASE TestingSystem;
USE TestingSystem;

DROP TABLE IF EXISTS Department;
CREATE TABLE Department (
	DepartmentID int AUTO_INCREMENT PRIMARY KEY,
	DepartmentName varchar(255) NOT NULL
)

DROP TABLE IF EXISTS Position;
CREATE TABLE `Position` (
	PositionID int AUTO_INCREMENT PRIMARY KEY,
	PositionName varchar(255) NOT NULL 
)

DROP TABLE IF EXISTS Account;
CREATE TABLE Account (
	AccountID int AUTO_INCREMENT PRIMARY KEY,
	Email varchar(100) NOT NULL UNIQUE KEY,
	Username varchar(255) NOT NULL UNIQUE KEY,
	FullName varchar(255) NOT NULL,
	Department_ID int NOT NULL ,
	FOREIGN KEY (Department_ID) REFERENCES Department(DepartmentID) ON DELETE CASCADE,
	Position_ID int NOT NULL ,
	FOREIGN KEY (Position_ID) REFERENCES `Position`(PositionID) ON DELETE CASCADE,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

DROP TABLE IF EXISTS `Group`;
CREATE TABLE `Group` (
	GroupID int AUTO_INCREMENT PRIMARY KEY,
	GroupName varchar(100) NOT NULL ,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account(AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

DROP TABLE IF EXISTS GroupAccount;
CREATE TABLE GroupAccount (
	GroupID int AUTO_INCREMENT PRIMARY KEY ,
	Account_ID int,
	FOREIGN KEY (Account_ID) REFERENCES Account(AccountID) ON DELETE CASCADE ,
	JoinDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

DROP TABLE IF EXISTS TypeQuestion;
CREATE TABLE TypeQuestion (
	TypeID int AUTO_INCREMENT PRIMARY KEY ,
	TypeName enum('Essay', 'Multiple-Choice') NOT NULL 
)

DROP TABLE IF EXISTS CategoryQuestion;
CREATE TABLE CategoryQuestion (
	CategoryID int AUTO_INCREMENT PRIMARY KEY ,
	CategoryName varchar(50) NOT NULL UNIQUE 
)

DROP TABLE IF EXISTS Question;
CREATE TABLE Question(
	QuestionID int AUTO_INCREMENT PRIMARY KEY ,
	Content varchar(255) NOT NULL ,
	Category_ID int,
	FOREIGN KEY (Category_ID) REFERENCES CategoryQuestion(CategoryID) ON DELETE CASCADE ,
	Type_ID int,
	FOREIGN KEY (Type_ID) REFERENCES TypeQuestion(TypeID) ON DELETE CASCADE ,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account (AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

DROP TABLE IF EXISTS Answer;
CREATE TABLE Answer(
	AnswerID int AUTO_INCREMENT PRIMARY KEY ,
	Content varchar(255) NOT NULL ,
	Question_ID int,
	FOREIGN KEY (Question_ID) REFERENCES Question(QuestionID) ON DELETE CASCADE ,
	isCorrect bit DEFAULT 1
)

DROP TABLE IF EXISTS Exam;
CREATE TABLE Exam(
	ExamID int AUTO_INCREMENT PRIMARY KEY ,
	`Code` varchar(50) NOT NULL UNIQUE ,
	Title varchar(50) NOT NULL UNIQUE,
	Category_ID int,
	FOREIGN KEY (Category_ID) REFERENCES CategoryQuestion(CategoryID) ON DELETE CASCADE ,
	Duration int UNSIGNED NOT NULL,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account (AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

DROP TABLE IF EXISTS ExamQuestion;
CREATE TABLE ExamQuestion(
	Exam_ID int ,
	FOREIGN KEY (Exam_ID) REFERENCES Exam(ExamID) ON DELETE CASCADE ,
	Question_ID int,
	FOREIGN KEY (Question_ID) REFERENCES Question(QuestionID) ON DELETE CASCADE 
)




