-- ==========================
-- DATABASE: job_system
-- ==========================

CREATE DATABASE IF NOT EXISTS job_system;
USE job_system;

-- ==========================
-- USERS TABLE
-- ==========================
CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================
-- JOBS TABLE
-- ==========================
CREATE TABLE IF NOT EXISTS jobs (
  job_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  company VARCHAR(255),
  description TEXT,
  location VARCHAR(100),
  posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================
-- USER-JOB RATING TABLE
-- ==========================
CREATE TABLE IF NOT EXISTS user_job_rating (
  user_id INT NOT NULL,
  job_id INT NOT NULL,
  rating FLOAT DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, job_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

-- ==========================
-- SAMPLE USERS
-- ==========================
INSERT INTO users (name, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com'),
('Charlie', 'charlie@example.com'),
('Dave', 'dave@example.com'),
('Eve', 'eve@example.com'),
('Frank', 'frank@example.com'),
('Grace', 'grace@example.com'),
('Hank', 'hank@example.com'),
('Ivy', 'ivy@example.com'),
('Jack', 'jack@example.com'),
('Karen', 'karen@example.com'),
('Leo', 'leo@example.com'),
('Mia', 'mia@example.com'),
('Nina', 'nina@example.com'),
('Oscar', 'oscar@example.com'),
('Paul', 'paul@example.com'),
('Quinn', 'quinn@example.com'),
('Rose', 'rose@example.com'),
('Sam', 'sam@example.com'),
('Tina', 'tina@example.com');

-- ==========================
-- SAMPLE JOBS
-- ==========================
INSERT INTO jobs (title, company, description, location) VALUES
('Backend Developer', 'TechCorp', 'Work with Python, FastAPI, MySQL', 'HCM'),
('Frontend Developer', 'Webify', 'React, TailwindCSS, TypeScript', 'HCM'),
('Data Scientist', 'AI Labs', 'Machine Learning, Python, TensorFlow', 'HN'),
('DevOps Engineer', 'CloudX', 'Docker, Kubernetes, CI/CD', 'Remote'),
('Mobile Developer', 'AppWorks', 'iOS/Android apps', 'HCM'),
('QA Engineer', 'Testify', 'Automated testing', 'HN'),
('Project Manager', 'ManageIt', 'Scrum, Agile', 'Remote'),
('Data Engineer', 'DataHub', 'ETL, Python, SQL', 'HN'),
('Cloud Engineer', 'CloudX', 'AWS, Azure, GCP', 'Remote'),
('Security Analyst', 'SecureIT', 'Cybersecurity, Pentest', 'HCM'),
('UX Designer', 'DesignPro', 'Figma, UI/UX', 'HCM'),
('System Administrator', 'InfraTech', 'Linux, Networking', 'Remote'),
('AI Engineer', 'BrainyTech', 'Deep Learning, Python', 'HN'),
('Business Analyst', 'BizSolve', 'Analytics, SQL', 'HCM'),
('Fullstack Developer', 'Webify', 'React + Node.js', 'Remote');

-- ==========================
-- SAMPLE RATINGS (ngẫu nhiên)
-- ==========================
INSERT INTO user_job_rating (user_id, job_id, rating) VALUES
-- Alice
(1,1,5),(1,2,4),(1,3,2),(1,5,3),(1,6,4),
-- Bob
(2,1,3),(2,3,5),(2,4,4),(2,6,2),(2,7,5),
-- Charlie
(3,2,5),(3,4,4),(3,7,3),(3,8,5),(3,10,4),
-- Dave
(4,1,2),(4,5,5),(4,6,4),(4,9,3),(4,12,4),
-- Eve
(5,3,4),(5,4,5),(5,7,2),(5,10,5),(5,11,3),
-- Frank
(6,2,3),(6,5,2),(6,8,4),(6,9,5),(6,14,4),
-- Grace
(7,1,4),(7,2,5),(7,5,3),(7,6,2),(7,9,4),
-- Hank
(8,2,3),(8,3,5),(8,4,4),(8,7,2),(8,10,5),
-- Ivy
(9,1,5),(9,4,4),(9,5,5),(9,8,3),(9,10,4),
-- Jack
(10,2,4),(10,3,2),(10,6,5),(10,7,4),(10,9,3),
-- Karen
(11,1,3),(11,4,5),(11,5,4),(11,8,5),(11,10,2),
-- Leo
(12,2,4),(12,3,5),(12,5,3),(12,7,4),(12,12,5),
-- Mia
(13,1,5),(13,6,4),(13,8,3),(13,9,5),(13,10,4),
-- Nina
(14,2,3),(14,4,5),(14,7,4),(14,8,3),(14,11,5),
-- Oscar
(15,1,4),(15,3,5),(15,5,4),(15,6,3),(15,9,5),
-- Paul
(16,2,5),(16,4,3),(16,6,4),(16,7,5),(16,12,3),
-- Quinn
(17,1,3),(17,3,4),(17,5,2),(17,8,5),(17,10,4),
-- Rose
(18,2,4),(18,4,5),(18,6,3),(18,9,4),(18,11,5),
-- Sam
(19,1,5),(19,3,3),(19,5,4),(19,7,5),(19,10,4),
-- Tina
(20,2,5),(20,4,4),(20,6,5),(20,8,3),(20,12,4);
