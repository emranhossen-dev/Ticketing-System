-- Football Ticket Booking System (PostgreSQL)

-- drop old tables first (respecting foreign key order)
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Matches;
DROP TABLE IF EXISTS Users;

-- 1. Users table
CREATE TABLE Users (
    user_id INT NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    role VARCHAR(30) NOT NULL,
    phone_number VARCHAR(20),

    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT chk_users_role CHECK (role IN ('Ticket Manager', 'Football Fan'))
);

-- 2. Matches table
CREATE TABLE Matches (
    match_id INT NOT NULL,
    fixture VARCHAR(150) NOT NULL,
    tournament_category VARCHAR(100) NOT NULL,
    base_ticket_price NUMERIC(10, 2) NOT NULL,
    match_status VARCHAR(20) NOT NULL,

    CONSTRAINT pk_matches PRIMARY KEY (match_id),
    CONSTRAINT chk_matches_base_price CHECK (base_ticket_price >= 0),
    CONSTRAINT chk_matches_status CHECK (
        match_status IN ('Available', 'Selling Fast', 'Sold Out', 'Postponed')
    )
);

-- 3. Bookings table
CREATE TABLE Bookings (
    booking_id INT NOT NULL,
    user_id INT NOT NULL,
    match_id INT NOT NULL,
    seat_number VARCHAR(20),
    payment_status VARCHAR(20),
    total_cost NUMERIC(10, 2) NOT NULL,

    CONSTRAINT pk_bookings PRIMARY KEY (booking_id),
    CONSTRAINT fk_bookings_user FOREIGN KEY (user_id) REFERENCES Users(user_id),
    CONSTRAINT fk_bookings_match FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    CONSTRAINT chk_bookings_total_cost CHECK (total_cost >= 0),
    CONSTRAINT chk_bookings_payment_status CHECK (
        payment_status IS NULL OR payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded')
    )
);
