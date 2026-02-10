USE soulnest_dbb;

-- 1. Users Table (Plain Text Password Storage as requested)
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'USER',
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Profiles Table
CREATE TABLE profiles (
    profile_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    dob DATE,
    religion VARCHAR(50),
    caste VARCHAR(50),
    mother_tongue VARCHAR(50),
    education VARCHAR(100),
    occupation VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50) DEFAULT 'India',
    profile_created_by VARCHAR(50) DEFAULT 'Self',
    about_me TEXT,
    profile_photo VARCHAR(255),
    phone_number VARCHAR(15),
    rashi VARCHAR(50),
    nakshathra VARCHAR(50),
    hobbies TEXT,
    blood_group VARCHAR(10),
    is_verified BOOLEAN DEFAULT FALSE,
    lifestyle TEXT,
    family_details TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 3. Interests Table
CREATE TABLE interests (
    interest_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 4. Photos Table
CREATE TABLE photos (
    photo_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    photo_path VARCHAR(255) NOT NULL,
    is_profile_photo BOOLEAN DEFAULT FALSE,
    status VARCHAR(20) DEFAULT 'APPROVED',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Admin account (Plain Text)
INSERT INTO users (email, password, role, status) VALUES ('admin@soulnest.com', 'admin123', 'ADMIN', 'ACTIVE');

-- 5. Messages Table
CREATE TABLE messages (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    message_text TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES users(user_id) ON DELETE CASCADE
);
-- 6. Subscriptions Table
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    plan_name VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    start_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 7. Shortlists Table
CREATE TABLE shortlists (
    shortlist_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    shortlisted_user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (shortlisted_user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY (user_id, shortlisted_user_id)
);

-- 8. Success Stories Table
CREATE TABLE success_stories (
    story_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    partner_name VARCHAR(100),
    story_text TEXT NOT NULL,
    photo_path VARCHAR(255),
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Add enhancements to Profiles
ALTER TABLE profiles ADD COLUMN height VARCHAR(10);
ALTER TABLE profiles ADD COLUMN weight VARCHAR(10);
ALTER TABLE profiles ADD COLUMN annual_income VARCHAR(50);
