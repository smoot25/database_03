USE mysql;
USE pethotel;
CREATE database pethotel;

-- clients 테이블
CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    client_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20),
    membership ENUM('basic', 'premium', 'vip')
);

-- pets 테이블
CREATE TABLE pets (
    pet_id INT PRIMARY KEY AUTO_INCREMENT,
    pet_name VARCHAR(15) NOT NULL,
    species VARCHAR(20),
    pet_age TINYINT,
    pet_gender ENUM('male', 'female'),
    distinction VARCHAR(80),
    clients_client_id INT,
    FOREIGN KEY (clients_client_id) REFERENCES clients(client_id)
);

-- hotel_room 테이블
CREATE TABLE hotel_room (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_unit ENUM('A', 'B'),
    room_number INT,
    room_floor ENUM('1F', '2F'),
    room_type ENUM('Standard', 'Deluxe', 'Executive'),
    room_price INT
);

-- reservation 테이블
CREATE TABLE reservation (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    check_in DATETIME,
    check_out DATETIME,
    check_as ENUM('Internet', 'Call', 'SNS'),
    requirement VARCHAR(100),
    hotel_room_room_id INT,
    clients_client_id INT,
    pets_pet_id INT,
    pets_clients_client_id INT,
    FOREIGN KEY (hotel_room_room_id) REFERENCES hotel_room(room_id),
    FOREIGN KEY (clients_client_id) REFERENCES clients(client_id),
    FOREIGN KEY (pets_pet_id) REFERENCES pets(pet_id)
);

-- service 테이블
CREATE TABLE service (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    service_name VARCHAR(45),
    service_timetaken TIME,
    service_price INT,
    reservation_reservation_id INT,
    reservation_hotel_room_room_id INT,
    FOREIGN KEY (reservation_reservation_id) REFERENCES reservation(reservation_id),
    FOREIGN KEY (reservation_hotel_room_room_id) REFERENCES hotel_room(room_id)
);
