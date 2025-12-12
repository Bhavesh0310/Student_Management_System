-- STUDENT MANAGEMENT SYSTEM 

CREATE DATABASE student_management;
USE student_management;

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(20) NOT NULL,   -- 7th, Btech 4 sem
    section VARCHAR(5)                 -- A, B
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender ENUM('M','F','O'),
    dob DATE,
    class_id INT,                      -- linked to classes table
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255),
    CONSTRAINT fk_students_class       -- constraint name 
        FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

CREATE TABLE subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    max_marks INT DEFAULT 100
);

CREATE TABLE marks (
    mark_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    exam_date DATE,
    marks_obtained INT,
    CONSTRAINT fk_marks_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_marks_subject
        FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);







