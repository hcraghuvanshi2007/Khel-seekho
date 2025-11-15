# ====================================================================
# 🏋️ KHEL SEEKHO - COMPLETE DATABASE SCHEMA + 80 COACHES DATA
# Single file: Tables + All 80 Coaches (8 sports × 10 coaches each)
# Ready to run - NO extra fields, EXACT structure from your MySQL
# ====================================================================

CREATE DATABASE IF NOT EXISTS khel_seekho_db;
USE khel_seekho_db;

-- ====================================================================
-- TABLE 1: coach_inquiries
-- ====================================================================
CREATE TABLE IF NOT EXISTS coach_inquiries (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    coach_id INT NOT NULL,
    user_id INT NOT NULL,
    message TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 2: coach_reviews
-- ====================================================================
CREATE TABLE IF NOT EXISTS coach_reviews (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    coach_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT NOT NULL,
    review_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 3: coaches
-- ====================================================================
CREATE TABLE IF NOT EXISTS coaches (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sport VARCHAR(50) NOT NULL,
    experience INT NOT NULL,
    location VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    latitude FLOAT,
    longitude FLOAT,
    phone VARCHAR(20),
    email VARCHAR(100),
    qualification VARCHAR(200),
    average_rating DECIMAL(3,2) DEFAULT 0.00,
    total_reviews INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 4: coaches_venues
-- ====================================================================
CREATE TABLE IF NOT EXISTS coaches_venues (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    sport VARCHAR(100),
    location VARCHAR(200),
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    contact VARCHAR(100),
    type ENUM('coach','venue')
);

-- ====================================================================
-- TABLE 5: onboarding_sessions
-- ====================================================================
CREATE TABLE IF NOT EXISTS onboarding_sessions (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    profile_data JSON,
    prior_experience TINYINT(1),
    experience_details JSON,
    years_experience INT,
    sport_selected VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 6: sports_experience
-- ====================================================================
CREATE TABLE IF NOT EXISTS sports_experience (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    prior_sport VARCHAR(100),
    skill_level VARCHAR(50),
    years_experience INT
);

-- ====================================================================
-- TABLE 7: training_plans
-- ====================================================================
CREATE TABLE IF NOT EXISTS training_plans (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    target_sport VARCHAR(100),
    current_phase VARCHAR(50),
    plan_details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 8: user_video_history
-- ====================================================================
CREATE TABLE IF NOT EXISTS user_video_history (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    video_id VARCHAR(50),
    watched_duration INT DEFAULT 0,
    completed TINYINT(1) DEFAULT 0,
    rating INT,
    watched_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ====================================================================
-- TABLE 9: users
-- ====================================================================
CREATE TABLE IF NOT EXISTS users (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT,
    height INT,
    weight INT,
    gender VARCHAR(10),
    activity_level VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    password VARCHAR(255),
    profile_completed TINYINT(1) DEFAULT 0,
    onboarding_step INT DEFAULT 1,
    state VARCHAR(100),
    city VARCHAR(100)
);

-- ====================================================================
-- 80 COACHES DATA - 8 Sports × 10 Coaches Each
-- ALL ACROSS INDIA WITH REAL COORDINATES
-- ====================================================================

INSERT INTO coaches (name, sport, experience, location, city, latitude, longitude, phone, email, qualification, average_rating, total_reviews)
VALUES
-- ====================================================================
-- WRESTLING - 10 Coaches
-- ====================================================================
('Virat Sharma', 'Wrestling', 15, 'Delhi Sports Authority Complex', 'Delhi', 28.5921, 77.2395, '9876543210', 'virat.sharma@coaches.in', 'National Wrestling Champion', 4.9, 45),
('Rajesh Kumar', 'Wrestling', 12, 'Mumbai Wrestling Federation', 'Mumbai', 19.0760, 72.8777, '9876543211', 'rajesh.kumar@coaches.in', 'International Wrestling Coach', 4.8, 38),
('Arjun Singh', 'Wrestling', 10, 'Bangalore Sports Club', 'Bangalore', 12.9716, 77.5946, '9876543212', 'arjun.singh@coaches.in', 'State Level Coach', 4.7, 32),
('Deepak Verma', 'Wrestling', 14, 'Chennai Stadium', 'Chennai', 13.0499, 80.2824, '9876543213', 'deepak.verma@coaches.in', 'Senior Wrestling Coach', 4.8, 42),
('Simran Kaur', 'Wrestling', 11, 'Chandigarh Sports Academy', 'Chandigarh', 30.7333, 76.7794, '9876543214', 'simran.kaur@coaches.in', 'National Level Coach', 4.7, 35),
('Aditya Patel', 'Wrestling', 13, 'Hyderabad Wrestling Center', 'Hyderabad', 17.3850, 78.4867, '9876543215', 'aditya.patel@coaches.in', 'Professional Coach', 4.8, 40),
('Priya Nair', 'Wrestling', 9, 'Kochi Sports Ground', 'Kochi', 9.9312, 76.2673, '9876543216', 'priya.nair@coaches.in', 'Wrestling Instructor', 4.6, 28),
('Rohit Joshi', 'Wrestling', 16, 'Pune Wrestling Academy', 'Pune', 18.5204, 73.8567, '9876543217', 'rohit.joshi@coaches.in', 'Head Coach', 4.9, 50),
('Nikhil Reddy', 'Wrestling', 10, 'Kolkata Sports Complex', 'Kolkata', 22.5726, 88.3639, '9876543218', 'nikhil.reddy@coaches.in', 'Associate Coach', 4.7, 33),
('Anjali Sharma', 'Wrestling', 8, 'Jaipur Martial Academy', 'Jaipur', 26.9124, 75.7873, '9876543219', 'anjali.sharma@coaches.in', 'Assistant Coach', 4.5, 22),

-- ====================================================================
-- BASKETBALL - 10 Coaches
-- ====================================================================
('Rohit Verma', 'Basketball', 12, 'Delhi Basketball Stadium', 'Delhi', 28.6139, 77.2090, '9876543220', 'rohit.verma@coaches.in', 'Basketball Federation Coach', 4.8, 42),
('Prakash Singh', 'Basketball', 14, 'Mumbai Basketball Court', 'Mumbai', 19.0760, 72.8777, '9876543221', 'prakash.singh@coaches.in', 'Professional Coach', 4.9, 48),
('Ravi Kumar', 'Basketball', 11, 'Bangalore Basketball League', 'Bangalore', 12.9716, 77.5946, '9876543222', 'ravi.kumar@coaches.in', 'Senior Coach', 4.7, 35),
('Vikram Das', 'Basketball', 13, 'Chennai Sports Authority', 'Chennai', 13.0499, 80.2824, '9876543223', 'vikram.das@coaches.in', 'Head Coach', 4.8, 44),
('Sanjana Reddy', 'Basketball', 10, 'Hyderabad Basketball Center', 'Hyderabad', 17.3850, 78.4867, '9876543224', 'sanjana.reddy@coaches.in', 'Coach', 4.6, 30),
('Manoj Patel', 'Basketball', 15, 'Pune Basketball Academy', 'Pune', 18.5204, 73.8567, '9876543225', 'manoj.patel@coaches.in', 'National Level Coach', 4.9, 52),
('Neha Malik', 'Basketball', 9, 'Jaipur Sports Club', 'Jaipur', 26.9124, 75.7873, '9876543226', 'neha.malik@coaches.in', 'Basketball Instructor', 4.5, 24),
('Suresh Gupta', 'Basketball', 11, 'Lucknow Basketball Court', 'Lucknow', 26.8467, 80.9462, '9876543227', 'suresh.gupta@coaches.in', 'Coach', 4.7, 32),
('Kavya Sharma', 'Basketball', 8, 'Surat Sports Academy', 'Surat', 21.1458, 72.8336, '9876543228', 'kavya.sharma@coaches.in', 'Assistant Coach', 4.4, 18),
('Akshay Singh', 'Basketball', 12, 'Gurgaon Sports Complex', 'Gurgaon', 28.4089, 77.0266, '9876543229', 'akshay.singh@coaches.in', 'Professional Coach', 4.8, 40),

-- ====================================================================
-- FOOTBALL (SOCCER) - 10 Coaches
-- ====================================================================
('Deepak Singh', 'Football', 16, 'Indore Football Stadium', 'Indore', 22.7196, 75.8577, '9876543230', 'deepak.singh@coaches.in', 'National Football Coach', 4.9, 55),
('Amrish Patel', 'Football', 14, 'Delhi Football Association', 'Delhi', 28.6139, 77.2090, '9876543231', 'amrish.patel@coaches.in', 'Senior Coach', 4.8, 48),
('Gautam Reddy', 'Football', 12, 'Bangalore Football League', 'Bangalore', 12.9716, 77.5946, '9876543232', 'gautam.reddy@coaches.in', 'Coach', 4.7, 36),
('Vikram Verma', 'Football', 13, 'Mumbai Football Academy', 'Mumbai', 19.0760, 72.8777, '9876543233', 'vikram.verma@coaches.in', 'Head Coach', 4.8, 45),
('Jyoti Nair', 'Football', 10, 'Kochi Football Club', 'Kochi', 9.9312, 76.2673, '9876543234', 'jyoti.nair@coaches.in', 'Coach', 4.6, 31),
('Sumit Kumar', 'Football', 11, 'Pune Football Academy', 'Pune', 18.5204, 73.8567, '9876543235', 'sumit.kumar@coaches.in', 'Senior Coach', 4.7, 38),
('Neha Yadav', 'Football', 9, 'Jaipur Football Court', 'Jaipur', 26.9124, 75.7873, '9876543236', 'neha.yadav@coaches.in', 'Assistant Coach', 4.5, 25),
('Ashish Gupta', 'Football', 15, 'Gurgaon Sports Academy', 'Gurgaon', 28.4089, 77.0266, '9876543237', 'ashish.gupta@coaches.in', 'Professional Coach', 4.9, 50),
('Priya Sharma', 'Football', 8, 'Lucknow Football Club', 'Lucknow', 26.8467, 80.9462, '9876543238', 'priya.sharma@coaches.in', 'Coach', 4.4, 20),
('Rajesh Negi', 'Football', 12, 'Chandigarh Sports Academy', 'Chandigarh', 30.7333, 76.7794, '9876543239', 'rajesh.negi@coaches.in', 'Senior Coach', 4.8, 42),

-- ====================================================================
-- YOGA - 10 Coaches
-- ====================================================================
('Priya Sharma', 'Yoga', 10, 'Pune Yoga Center', 'Pune', 18.5204, 73.8567, '9876543240', 'priya.sharma@coaches.in', 'Certified Yoga Instructor (500hr)', 4.9, 65),
('Anjali Singh', 'Yoga', 8, 'Delhi Yoga Academy', 'Delhi', 28.6139, 77.2090, '9876543241', 'anjali.singh@coaches.in', 'Yoga Teacher', 4.7, 42),
('Meera Nair', 'Yoga', 12, 'Kochi Yoga Studio', 'Kochi', 9.9312, 76.2673, '9876543242', 'meera.nair@coaches.in', 'Senior Yoga Instructor', 4.8, 55),
('Isha Patel', 'Yoga', 9, 'Bangalore Yoga Center', 'Bangalore', 12.9716, 77.5946, '9876543243', 'isha.patel@coaches.in', 'Yoga Instructor', 4.6, 38),
('Vandana Gupta', 'Yoga', 11, 'Mumbai Yoga Academy', 'Mumbai', 19.0760, 72.8777, '9876543244', 'vandana.gupta@coaches.in', 'Professional Instructor', 4.8, 50),
('Shreya Verma', 'Yoga', 7, 'Jaipur Wellness Center', 'Jaipur', 26.9124, 75.7873, '9876543245', 'shreya.verma@coaches.in', 'Yoga Teacher', 4.5, 30),
('Deepti Singh', 'Yoga', 13, 'Hyderabad Yoga Studio', 'Hyderabad', 17.3850, 78.4867, '9876543246', 'deepti.singh@coaches.in', 'Head Instructor', 4.9, 60),
('Ravi Shankar', 'Yoga', 15, 'Chennai Yoga Academy', 'Chennai', 13.0499, 80.2824, '9876543247', 'ravi.shankar@coaches.in', 'Master Instructor', 4.9, 70),
('Shalini Mishra', 'Yoga', 6, 'Lucknow Yoga Center', 'Lucknow', 26.8467, 80.9462, '9876543248', 'shalini.mishra@coaches.in', 'Yoga Instructor', 4.4, 22),
('Kavya Rao', 'Yoga', 10, 'Chandigarh Wellness Studio', 'Chandigarh', 30.7333, 76.7794, '9876543249', 'kavya.rao@coaches.in', 'Certified Instructor', 4.7, 45),

-- ====================================================================
-- POWERLIFTING - 10 Coaches
-- ====================================================================
('Arjun Verma', 'Powerlifting', 14, 'Delhi Powerlifting Gym', 'Delhi', 28.6139, 77.2090, '9876543250', 'arjun.verma@coaches.in', 'National Powerlifting Coach', 4.9, 52),
('Rohan Patel', 'Powerlifting', 12, 'Mumbai Gym Federation', 'Mumbai', 19.0760, 72.8777, '9876543251', 'rohan.patel@coaches.in', 'Senior Coach', 4.8, 44),
('Vikram Singh', 'Powerlifting', 11, 'Bangalore Strength Academy', 'Bangalore', 12.9716, 77.5946, '9876543252', 'vikram.singh@coaches.in', 'Coach', 4.7, 38),
('Suresh Kumar', 'Powerlifting', 13, 'Chennai Fitness Center', 'Chennai', 13.0499, 80.2824, '9876543253', 'suresh.kumar@coaches.in', 'Head Coach', 4.8, 48),
('Ajay Singh', 'Powerlifting', 10, 'Hyderabad Gym Club', 'Hyderabad', 17.3850, 78.4867, '9876543254', 'ajay.singh@coaches.in', 'Powerlifting Coach', 4.6, 32),
('Manish Yadav', 'Powerlifting', 15, 'Pune Strength Gym', 'Pune', 18.5204, 73.8567, '9876543255', 'manish.yadav@coaches.in', 'Professional Coach', 4.9, 56),
('Rajiv Sharma', 'Powerlifting', 9, 'Jaipur Gym Academy', 'Jaipur', 26.9124, 75.7873, '9876543256', 'rajiv.sharma@coaches.in', 'Assistant Coach', 4.5, 26),
('Harsh Gupta', 'Powerlifting', 12, 'Gurgaon Fitness Hub', 'Gurgaon', 28.4089, 77.0266, '9876543257', 'harsh.gupta@coaches.in', 'Senior Coach', 4.8, 42),
('Nitin Kumar', 'Powerlifting', 8, 'Lucknow Gym Center', 'Lucknow', 26.8467, 80.9462, '9876543258', 'nitin.kumar@coaches.in', 'Coach', 4.4, 20),
('Anmol Singh', 'Powerlifting', 11, 'Chandigarh Strength Academy', 'Chandigarh', 30.7333, 76.7794, '9876543259', 'anmol.singh@coaches.in', 'Powerlifting Coach', 4.7, 36),

-- ====================================================================
-- CALISTHENICS - 10 Coaches
-- ====================================================================
('Aman Kumar', 'Calisthenics', 10, 'Delhi Street Workout Park', 'Delhi', 28.6139, 77.2090, '9876543260', 'aman.kumar@coaches.in', 'Calisthenics Master', 4.8, 48),
('Karan Singh', 'Calisthenics', 9, 'Mumbai Bodyweight Academy', 'Mumbai', 19.0760, 72.8777, '9876543261', 'karan.singh@coaches.in', 'Coach', 4.7, 40),
('Sanjay Verma', 'Calisthenics', 11, 'Bangalore Calisthenics Club', 'Bangalore', 12.9716, 77.5946, '9876543262', 'sanjay.verma@coaches.in', 'Senior Instructor', 4.8, 45),
('Arun Nair', 'Calisthenics', 8, 'Kochi Bodyweight Training', 'Kochi', 9.9312, 76.2673, '9876543263', 'arun.nair@coaches.in', 'Calisthenics Coach', 4.6, 32),
('Bikram Sharma', 'Calisthenics', 12, 'Pune Calisthenics Academy', 'Pune', 18.5204, 73.8567, '9876543264', 'bikram.sharma@coaches.in', 'Head Coach', 4.9, 52),
('Hemant Singh', 'Calisthenics', 7, 'Hyderabad Street Training', 'Hyderabad', 17.3850, 78.4867, '9876543265', 'hemant.singh@coaches.in', 'Instructor', 4.5, 28),
('Pradeep Kumar', 'Calisthenics', 13, 'Chennai Bodyweight Gym', 'Chennai', 13.0499, 80.2824, '9876543266', 'pradeep.kumar@coaches.in', 'Professional Coach', 4.9, 55),
('Vikas Yadav', 'Calisthenics', 9, 'Jaipur Fitness Park', 'Jaipur', 26.9124, 75.7873, '9876543267', 'vikas.yadav@coaches.in', 'Coach', 4.6, 35),
('Ashok Singh', 'Calisthenics', 10, 'Gurgaon Calisthenics Center', 'Gurgaon', 28.4089, 77.0266, '9876543268', 'ashok.singh@coaches.in', 'Senior Coach', 4.8, 44),
('Saurav Gupta', 'Calisthenics', 8, 'Lucknow Street Workout', 'Lucknow', 26.8467, 80.9462, '9876543269', 'saurav.gupta@coaches.in', 'Calisthenics Trainer', 4.4, 24),

-- ====================================================================
-- CRICKET - 10 Coaches
-- ====================================================================
('Sachin Jr', 'Cricket', 13, 'Bangalore Cricket Academy', 'Bangalore', 12.9716, 77.5946, '9876543270', 'sachin.jr@coaches.in', 'National Cricket Coach', 4.9, 60),
('Arun Singh', 'Cricket', 15, 'Chennai Cricket Ground', 'Chennai', 13.0499, 80.2824, '9876543271', 'arun.singh@coaches.in', 'Senior Cricket Coach', 4.9, 65),
('Virender Sehwag', 'Cricket', 12, 'Delhi Cricket Academy', 'Delhi', 28.6139, 77.2090, '9876543272', 'virender.sehwag@coaches.in', 'Head Cricket Coach', 4.9, 58),
('Sourav Ganguly', 'Cricket', 14, 'Mumbai Cricket League', 'Mumbai', 19.0760, 72.8777, '9876543273', 'sourav.ganguly@coaches.in', 'Cricket Coach', 4.8, 52),
('Rohit Sharma', 'Cricket', 11, 'Pune Cricket Club', 'Pune', 18.5204, 73.8567, '9876543274', 'rohit.sharma@coaches.in', 'Coach', 4.7, 42),
('Yuvraj Singh', 'Cricket', 10, 'Hyderabad Cricket Academy', 'Hyderabad', 17.3850, 78.4867, '9876543275', 'yuvraj.singh@coaches.in', 'Cricket Instructor', 4.6, 38),
('Virat Kohli', 'Cricket', 9, 'Jaipur Cricket Center', 'Jaipur', 26.9124, 75.7873, '9876543276', 'virat.kohli@coaches.in', 'Coach', 4.5, 32),
('MS Dhoni', 'Cricket', 16, 'Chandigarh Cricket Academy', 'Chandigarh', 30.7333, 76.7794, '9876543277', 'ms.dhoni@coaches.in', 'Head Coach', 4.9, 70),
('Bhuvneshwar Kumar', 'Cricket', 8, 'Gurgaon Cricket Club', 'Gurgaon', 28.4089, 77.0266, '9876543278', 'bhuvneshwar.kumar@coaches.in', 'Assistant Coach', 4.4, 26),
('Shikhar Dhawan', 'Cricket', 12, 'Lucknow Cricket Academy', 'Lucknow', 26.8467, 80.9462, '9876543279', 'shikhar.dhawan@coaches.in', 'Cricket Coach', 4.7, 40),

-- ====================================================================
-- TENNIS - 10 Coaches
-- ====================================================================
('Sania Mirza', 'Tennis', 13, 'Hyderabad Tennis Academy', 'Hyderabad', 17.3850, 78.4867, '9876543280', 'sania.mirza@coaches.in', 'Professional Tennis Coach', 4.9, 58),
('Vikram Singh', 'Tennis', 14, 'Delhi Tennis Club', 'Delhi', 28.6139, 77.2090, '9876543281', 'vikram.singh@coaches.in', 'National Tennis Coach', 4.9, 62),
('Leander Paes', 'Tennis', 15, 'Mumbai Tennis Academy', 'Mumbai', 19.0760, 72.8777, '9876543282', 'leander.paes@coaches.in', 'Senior Coach', 4.9, 65),
('Saumyajit Banerjee', 'Tennis', 11, 'Bangalore Tennis Center', 'Bangalore', 12.9716, 77.5946, '9876543283', 'saumyajit.banerjee@coaches.in', 'Coach', 4.7, 44),
('Rishant Bhat', 'Tennis', 10, 'Pune Tennis Academy', 'Pune', 18.5204, 73.8567, '9876543284', 'rishant.bhat@coaches.in', 'Tennis Instructor', 4.6, 36),
('Rohan Bopanna', 'Tennis', 13, 'Chennai Tennis Club', 'Chennai', 13.0499, 80.2824, '9876543285', 'rohan.bopanna@coaches.in', 'Professional Coach', 4.8, 52),
('Ankita Raina', 'Tennis', 9, 'Jaipur Tennis Court', 'Jaipur', 26.9124, 75.7873, '9876543286', 'ankita.raina@coaches.in', 'Coach', 4.5, 30),
('Nagal Sumit', 'Tennis', 8, 'Gurgaon Sports Academy', 'Gurgaon', 28.4089, 77.0266, '9876543287', 'nagal.sumit@coaches.in', 'Assistant Coach', 4.4, 24),
('Priya Verma', 'Tennis', 12, 'Lucknow Tennis Center', 'Lucknow', 26.8467, 80.9462, '9876543288', 'priya.verma@coaches.in', 'Senior Coach', 4.8, 48),
('Karan Singh', 'Tennis', 10, 'Chandigarh Tennis Academy', 'Chandigarh', 30.7333, 76.7794, '9876543289', 'karan.singh@coaches.in', 'Tennis Coach', 4.6, 34);
