CREATE DATABASE labsample;

use labsample;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(255) NOT NULL UNIQUE,
    u_password VARCHAR(64) NOT NULL,
    phone_number VARCHAR(20)
);



CREATE TABLE samples (
    sample_id VARCHAR(50) PRIMARY KEY,
    description VARCHAR(255),
    requested_by VARCHAR(100),
    status VARCHAR(50),
    created_date TIMESTAMP DEFAULT
    CURRENT_TIMESTAMP
);