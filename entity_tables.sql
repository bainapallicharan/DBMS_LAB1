 CREATE TABLE Student (
    Student_ID VARCHAR2(20) PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Gender VARCHAR2(20) CHECK (Gender IN ('Male', 'Female', 'Other')),
    Dob DATE NOT NULL,
    /**Age NUMBER(3) CHECK (Age BETWEEN 0 AND 120),**/
    Batch NUMBER(15),
    Village VARCHAR2(50),
    District VARCHAR2(50),
    State VARCHAR2(50),
    /**CGPA NUMBER(4,2) CHECK (CGPA BETWEEN 0 AND 10),**/
    Dept_ID VARCHAR2(20),
    FOREIGN KEY (Dept_ID) REFERENCES Department (Dept_ID)
 );
 CREATE TABLE Student_Phone (
    Student_ID VARCHAR2(20),
    Phone_No NUMBER(15) NOT NULL,
    PRIMARY KEY (Student_ID,Phone_No),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID) ON DELETE CASCADE 
 );
CREATE TABLE Faculty (
    Faculty_ID VARCHAR2(20) PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Gender VARCHAR2(20) CHECK (Gender IN ('Male', 'Female', 'Other')),
    Dob DATE NOT NULL,
    Age NUMBER(3) CHECK (Age > 0),
    Salary NUMBER(10,2) CHECK (Salary >0),
    FOREIGN KEY (Dept_ID) REFERENCES Department (Dept_ID)
);    
CREATE TABLE Faculty_Phone (
    Faculty_ID VARCHAR2(50),
    Phone_No NUMBER(15) NOT NULL,
    PRIMARY KEY (Faculty_ID,Phone_No),
    FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID) ON DELETE CASCADE
);
   
CREATE TABLE Department (
    Dept_ID VARCHAR2(20) PRIMARY KEY,
    HOD VARCHAR2(20) NOT NULL,
    Dept_Name VARCHAR2(20) NOT NULL
);
CREATE TABLE Class (
    Dept_ID VARCHAR2(20),
    CR CHARVAR2(100) NOT NULL,
    Section_Name VARCHAR2(20) NOT NULL,
    PRIMARY KEY (Dept_ID,Section_Name),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID) ON DELETE CASCADE
);
CREATE TABLE Enrollment (
    Enrollment_ID VARCHAR2(20) PRIMARY KEY,
    Grades NUMBER(3) NOT NULL,
    Semester NUMBER(3) CHECK (Semester BETWEEN 1 AND 8),
    Student_ID VARCHAR2(20),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
);
CREATE TABLE Course (
    Course_Name VARCHAR2(100),
    Course_Code VARCHAR2(20),
    Credits NUMBER(2) NOT NULL,
    Course_Duration VARCHAR2(20) NOT NULL,
    PRIMARY KEY (Course_Code,Course_Name),
    Enrollment_ID VARCHAR2(20),
    Dept_ID VARCHAR2(20),
    FOREIGN KEY (Dept_ID) REFERENCES Department (Dept_ID),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);
CREATE TABLE Exam (
    Exam_Name VARCHAR2(50) PRIMARY KEY,
    Exam_Type VARCHAR(30) NOT NULL,
    Exam_Date DATE NOT NULL,
    Duration NUMBER(5) NOT NULL,
    Marks NUMBER(5) NIT NULL,
    Course_Name VARCHAR2(100),
    Course_Code VARCHAR2(20),
    FOREIGN KEY (Course_Code,Course_Name) REFERENCES Course(Course_Code,Course_Name)
);
