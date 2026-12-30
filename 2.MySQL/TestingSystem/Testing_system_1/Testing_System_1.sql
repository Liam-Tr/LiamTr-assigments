
DROP DATABASE IF EXISTS TestingSystem;
CREATE DATABASE TestingSystem;
USE TestingSystem;

DROP TABLE IF EXISTS
  ExamQuestion,
  Answer,
  Exam,
  Question,
  GroupAccount,
  `Group`,
  Account,
  CategoryQuestion,
  TypeQuestion,
  `Position`,
  Department;

-- create table 1: Department
CREATE TABLE Department (
	DepartmentID int AUTO_INCREMENT PRIMARY KEY,
	DepartmentName varchar(255) NOT NULL
)

-- create table 2: Posittion
CREATE TABLE `Position` (
	PositionID int AUTO_INCREMENT PRIMARY KEY,
	PositionName varchar(255) NOT NULL 
)

-- create table 3: Account
CREATE TABLE Account (
	AccountID int AUTO_INCREMENT PRIMARY KEY,
	Email varchar(100) NOT NULL UNIQUE KEY,
	Username varchar(255) NOT NULL UNIQUE KEY,
	FullName varchar(255) NOT NULL,
	DepartmentID int NOT NULL ,
	FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID) ON DELETE CASCADE,
	PositionID int NOT NULL ,
	FOREIGN KEY (PositionID) REFERENCES `Position`(PositionID) ON DELETE CASCADE,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

-- create table 4: Group
CREATE TABLE `Group` (
	GroupID int AUTO_INCREMENT PRIMARY KEY,
	GroupName varchar(100) NOT NULL ,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account(AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

-- create table 5: GroupAccount
CREATE TABLE GroupAccount (
	GroupID int AUTO_INCREMENT PRIMARY KEY ,
	AccountID int,
	FOREIGN KEY (AccountID) REFERENCES Account(AccountID) ON DELETE CASCADE ,
	JoinDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

-- create table 6: TypeQuestion
CREATE TABLE TypeQuestion (
	TypeID int AUTO_INCREMENT PRIMARY KEY ,
	TypeName enum('Essay', 'Multiple-Choice') NOT NULL 
)

-- create table 7: CategoryQuestion
CREATE TABLE CategoryQuestion (
	CategoryID int AUTO_INCREMENT PRIMARY KEY ,
	CategoryName varchar(50) NOT NULL UNIQUE 
)

-- create table 8: Question
CREATE TABLE Question(
	QuestionID int AUTO_INCREMENT PRIMARY KEY ,
	Content varchar(255) NOT NULL ,
	CategoryID int,
	FOREIGN KEY (CategoryID) REFERENCES CategoryQuestion(CategoryID) ON DELETE CASCADE ,
	TypeID int,
	FOREIGN KEY (TypeID) REFERENCES TypeQuestion(TypeID) ON DELETE CASCADE ,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account (AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

-- create table 9: Answer
CREATE TABLE Answer(
	AnswerID int AUTO_INCREMENT PRIMARY KEY ,
	Content varchar(255) NOT NULL ,
	QuestionID int,
	FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID) ON DELETE CASCADE ,
	isCorrect bit DEFAULT 1
)

-- create table 10: Exam
CREATE TABLE Exam(
	ExamID int AUTO_INCREMENT PRIMARY KEY ,
	`Code` varchar(50) NOT NULL UNIQUE ,
	Title varchar(50) NOT NULL UNIQUE,
	CategoryID int,
	FOREIGN KEY (CategoryID) REFERENCES CategoryQuestion(CategoryID) ON DELETE CASCADE ,
	Duration int UNSIGNED NOT NULL,
	CreatorID int,
	FOREIGN KEY (CreatorID) REFERENCES Account (AccountID) ON DELETE CASCADE ,
	CreateDate Datetime DEFAULT CURRENT_TIMESTAMP()
)

-- create table 11: ExamQuestion
CREATE TABLE ExamQuestion(
	ExamID int ,
	FOREIGN KEY (ExamID) REFERENCES Exam(ExamID) ON DELETE CASCADE ,
	QuestionID int,
	FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID) ON DELETE CASCADE 
)




