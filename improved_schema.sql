CREATE DATABASE IF NOT EXISTS gym_management_system_v2;
USE gym_management_system_v2;

CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE memberships (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    membership_type VARCHAR(100) NOT NULL,
    duration VARCHAR(100) NOT NULL,
    price DOUBLE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE user_memberships (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    membership_id BIGINT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    CONSTRAINT fk_um_user FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_um_membership FOREIGN KEY (membership_id)
        REFERENCES memberships(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;
