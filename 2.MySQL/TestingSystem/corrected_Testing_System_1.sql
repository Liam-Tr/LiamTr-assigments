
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
	GroupID	int NOT NULL,
    AccountID int  NOT NULL,
    JoinDate Datetime DEFAULT CURRENT_TIMESTAMP(),
    PRIMARY KEY (GroupID,AccountID),
  	FOREIGN KEY (GroupID) REFERENCES `Group`(GroupID),
  	FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
)

ALTER TABLE GroupAccount
  DROP PRIMARY KEY,
  ADD PRIMARY KEY (GroupID, AccountID);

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


-- INSERT --

-- table 1: Department
INSERT INTO Department (DepartmentID , DepartmentName ) VALUES (1, 'Kỹ Thuật');
INSERT INTO Department ( DepartmentName ) VALUES ('Kỹ Thuật');
INSERT INTO Department ( DepartmentName ) VALUES ('Kỹ Thuật'), ('BOD'), ('Marketing'), ('Sale');

DELETE FROM Department WHERE DepartmentID IN (1);


/*============================== INSERT DATABASE =======================================*/
/*======================================================================================*/
-- Add data Department
INSERT INTO Department(DepartmentName) 
VALUES
						(N'Marketing'	),
						(N'Sale'		),
						(N'Bảo vệ'		),
						(N'Nhân sự'		),
						(N'Kỹ thuật'	),
						(N'Tài chính'	),
						(N'Phó giám đốc'),
						(N'Giám đốc'	),
						(N'Thư kí'		),
						(N'Bán hàng'	);
    
-- Add data position
INSERT INTO Position	(PositionName	) 
VALUES 					('Dev'			),
						('Test'			),
						('Scrum Master'	),
						('PM'			); 


-- Add data Account
INSERT INTO `Account`(Email								, Username			, FullName				, DepartmentID	, PositionID, CreateDate)
VALUES 				('Email1@gmail.com'				, 'Username1'		,'Fullname1'				,   '5'			,   '1'		,'2020-03-05'),
					('Email2@gmail.com'				, 'Username2'		,'Fullname2'				,   '1'			,   '2'		,'2020-03-05'),
                    ('Email3@gmail.com'				, 'Username3'		,'Fullname3'				,   '2'			,   '2'		,'2020-03-07'),
                    ('Email4@gmail.com'				, 'Username4'		,'Fullname4'				,   '3'			,   '4'		,'2020-03-08'),
                    ('Email5@gmail.com'				, 'Username5'		,'Fullname5'				,   '4'			,   '4'		,'2020-03-10'),
                    ('Email6@gmail.com'				, 'Username6'		,'Fullname6'				,   '6'			,   '3'		,'2020-04-05'),
                    ('Email7@gmail.com'				, 'Username7'		,'Fullname7'				,   '2'			,   '2'		, NULL		),
                    ('Email8@gmail.com'				, 'Username8'		,'Fullname8'				,   '8'			,   '1'		,'2020-04-07'),
                    ('Email9@gmail.com'				, 'Username9'		,'Fullname9'				,   '2'			,   '2'		,'2020-04-07'),
                    ('Email10@gmail.com'			, 'Username10'		,'Fullname10'				,   '10'		,   '1'		,'2020-04-09');

-- Add data Group
INSERT INTO `Group`	(  GroupName			, CreatorID		, CreateDate)
VALUES 				(N'Testing System'		,   5			,'2019-03-05'),
					(N'Development'			,   1			,'2020-03-07'),
                    (N'VTI Sale 01'			,   2			,'2020-03-09'),
                    (N'VTI Sale 02'			,   3			,'2020-03-10'),
                    (N'VTI Sale 03'			,   4			,'2020-03-28'),
                    (N'VTI Creator'			,   6			,'2020-04-06'),
                    (N'VTI Marketing 01'	,   7			,'2020-04-07'),
                    (N'Management'			,   8			,'2020-04-08'),
                    (N'Chat with love'		,   9			,'2020-04-09'),
                    (N'Vi Ti Ai'			,   10			,'2020-04-10');

-- Add data GroupAccount
INSERT INTO `GroupAccount`	(  GroupID	, AccountID	, JoinDate	 )
VALUES 						(	1		,    1		,'2019-03-05'),
							(	1		,    2		,'2020-03-07'),
							(	3		,    3		,'2020-03-09'),
							(	3		,    4		,'2020-03-10'),
							(	5		,    5		,'2020-03-28'),
							(	1		,    3		,'2020-04-06'),
							(	1		,    7		,'2020-04-07'),
							(	8		,    3		,'2020-04-08'),
							(	1		,    9		,'2020-04-09'),
							(	10		,    10		,'2020-04-10');


-- Add data TypeQuestion
INSERT INTO TypeQuestion	(TypeName			) 
VALUES 						('Essay'			), 
							('Multiple-Choice'	); 


-- Add data CategoryQuestion
INSERT INTO CategoryQuestion		(CategoryName	)
VALUES 								('Java'			),
									('ASP.NET'		),
									('ADO.NET'		),
									('SQL'			),
									('Postman'		),
									('Ruby'			),
									('Python'		),
									('C++'			),
									('C Sharp'		),
									('PHP'			);
													
-- Add data Question
INSERT INTO Question	(Content			, CategoryID, TypeID		, CreatorID	, CreateDate )
VALUES 					(N'Câu hỏi về Java'	,	1		,   '1'			,   '2'		,'2020-04-05'),
						(N'Câu Hỏi về PHP'	,	10		,   '2'			,   '2'		,'2020-04-05'),
						(N'Hỏi về C#'		,	9		,   '2'			,   '3'		,'2020-04-06'),
						(N'Hỏi về Ruby'		,	6		,   '1'			,   '4'		,'2020-04-06'),
						(N'Hỏi về Postman'	,	5		,   '1'			,   '5'		,'2020-04-06'),
						(N'Hỏi về ADO.NET'	,	3		,   '2'			,   '6'		,'2020-04-06'),
						(N'Hỏi về ASP.NET'	,	2		,   '1'			,   '7'		,'2020-04-06'),
						(N'Hỏi về C++'		,	8		,   '1'			,   '8'		,'2020-04-07'),
						(N'Hỏi về SQL'		,	4		,   '2'			,   '9'		,'2020-04-07'),
						(N'Hỏi về Python'	,	7		,   '1'			,   '10'	,'2020-04-07');

-- Add data Answers
INSERT INTO Answer	(  Content		, QuestionID	, isCorrect	)
VALUES 				(N'Trả lời 01'	,   1			,	0		),
					(N'Trả lời 02'	,   1			,	1		),
                    (N'Trả lời 03'	,   1			,	0		),
                    (N'Trả lời 04'	,   1			,	1		),
                    (N'Trả lời 05'	,   2			,	1		),
                    (N'Trả lời 06'	,   3			,	1		),
                    (N'Trả lời 07'	,   4			,	0		),
                    (N'Trả lời 08'	,   8			,	0		),
                    (N'Trả lời 09'	,   9			,	1		),
                    (N'Trả lời 10'	,   10			,	1		);
	
-- Add data Exam
INSERT INTO Exam	(`Code`			, Title					, CategoryID	, Duration	, CreatorID		, CreateDate )
VALUES 				('VTIQ001'		, N'Đề thi C#'			,	1			,	60		,   '5'			,'2019-04-05'),
					('VTIQ002'		, N'Đề thi PHP'			,	10			,	60		,   '2'			,'2019-04-05'),
                    ('VTIQ003'		, N'Đề thi C++'			,	9			,	120		,   '2'			,'2019-04-07'),
                    ('VTIQ004'		, N'Đề thi Java'		,	6			,	60		,   '3'			,'2020-04-08'),
                    ('VTIQ005'		, N'Đề thi Ruby'		,	5			,	120		,   '4'			,'2020-04-10'),
                    ('VTIQ006'		, N'Đề thi Postman'		,	3			,	60		,   '6'			,'2020-04-05'),
                    ('VTIQ007'		, N'Đề thi SQL'			,	2			,	60		,   '7'			,'2020-04-05'),
                    ('VTIQ008'		, N'Đề thi Python'		,	8			,	60		,   '8'			,'2020-04-07'),
                    ('VTIQ009'		, N'Đề thi ADO.NET'		,	4			,	90		,   '9'			,'2020-04-07'),
                    ('VTIQ010'		, N'Đề thi ASP.NET'		,	7			,	90		,   '10'		,'2020-04-08');
                    
                    
-- Add data ExamQuestion
INSERT INTO ExamQuestion(ExamID	, QuestionID	) 
VALUES 					(	1	,		5		),
						(	2	,		10		), 
						(	3	,		4		), 
						(	4	,		3		), 
						(	5	,		7		), 
						(	6	,		10		), 
						(	7	,		2		), 
						(	8	,		10		), 
						(	9	,		9		), 
						(	10	,		8		); 




