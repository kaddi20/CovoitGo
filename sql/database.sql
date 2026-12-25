CREATE DATABASE covoitgo;
USE covoitgo;
CREATE TABLE users(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone varchar(20) NOT NULL,
    password VARCHAR(100) NOT NULL
);
CREATE TABLE trips(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    ville_depart varchar(40) NOT NULL,
    ville_arrive varchar(40) NOT NULL,
    date_depart DATE NOT NULL,
    heure TIME NOT NULL,
    prix DECIMAL(10,2) NOT NULL CHECK ( prix>0 ),
    nombre_places  INT NOT NULL,
    conducteur_id INT NOT NULL,
    FOREIGN KEY (conducteur_id) REFERENCES users(id)
);
CREATE TABLE reservations(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    status ENUM('en_attente','confirmee','annulee') NOT NULL DEFAULT 'en_attente',
    nombre_places INT NOT NULL CHECK (nombre_places > 0),
    user_id INT NOT NULL,
    trip_id INT NOT NULL,
    FOREIGN KEY (trip_id) REFERENCES trips(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE reviews(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    commentaire TEXT,
    reservation_id INT NOT NULL,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id)
);