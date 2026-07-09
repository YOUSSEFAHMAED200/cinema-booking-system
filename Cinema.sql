create database Cinema;
use Cinema;

CREATE TABLE employee (
    ID INT PRIMARY KEY,
    [Name] VARCHAR(100)unique,
    position VARCHAR(50)
);

CREATE TABLE halls (
    [Name] VARCHAR(100) PRIMARY KEY,
    Number_h INT,
    Manager_ID INT,
    FOREIGN KEY (Manager_ID) REFERENCES employee(ID)
);

CREATE TABLE Movie (
    Name_m VARCHAR(150) PRIMARY KEY,
    Movie_Time INT
);

CREATE TABLE Client (
    Name_c VARCHAR(100) PRIMARY KEY,
    Phone VARCHAR(20)
);

CREATE TABLE Seats (
    Number_s INT PRIMARY KEY,
    Position_s VARCHAR(50),
    halls_Name VARCHAR(100),
    FOREIGN KEY (halls_Name) REFERENCES halls(Name)
);

CREATE TABLE Works (
    employee_ID INT,
    halls_Name VARCHAR(100),
    PRIMARY KEY (employee_ID, halls_Name),
    FOREIGN KEY (employee_ID) REFERENCES employee(ID),
    FOREIGN KEY (halls_Name) REFERENCES halls(Name)
);

CREATE TABLE Book (
    ID_B INT PRIMARY KEY,
    Movie_Name_m VARCHAR(150),
    Client_Name_c VARCHAR(100),
    FOREIGN KEY (Movie_Name_m) REFERENCES Movie(Name_m),
    FOREIGN KEY (Client_Name_c) REFERENCES Client(Name_c)
);

CREATE TABLE [Take] (
    Client_Name_c VARCHAR(100),
    Seats_Number_s INT,
    PRIMARY KEY (Client_Name_c, Seats_Number_s),
    FOREIGN KEY (Client_Name_c) REFERENCES Client(Name_c),
    FOREIGN KEY (Seats_Number_s) REFERENCES Seats(Number_s)
);
INSERT INTO employee (ID, [Name], position) VALUES
(1, 'Ahmed Mostafa', 'Manager'),
(2, 'Sara Ali', 'Cashier'),
(3, 'Omar Khaled', 'Usher');

INSERT INTO halls (Name, Number_h, Manager_ID) VALUES
('Hall A', 50, 1),
('Hall B', 80, 1);

INSERT INTO Movie (Name_m, Movie_Time) VALUES
('Avatar 3', 165),
('Inception 2', 140);

INSERT INTO Client (Name_c, Phone) VALUES
('Mohamed Adel', '01012345678'),
('Nour Hassan', '01198765432');

INSERT INTO Seats (Number_s, Position_s, halls_Name) VALUES
(1, 'Normal', 'Hall A'),
(2, 'VIP', 'Hall A'),
(3, 'Normal', 'Hall B');

INSERT INTO Works (employee_ID, halls_Name) VALUES
(2, 'Hall A'),
(3, 'Hall A'),
(2, 'Hall B');

INSERT INTO Book (ID_B, Movie_Name_m, Client_Name_c) VALUES
(1, 'Avatar 3', 'Mohamed Adel'),
(2, 'Inception 2', 'Nour Hassan');

INSERT INTO Take (Client_Name_c, Seats_Number_s) VALUES
('Mohamed Adel', 1),
('Nour Hassan', 3);
SELECT * FROM employee;
SELECT * FROM halls;
SELECT * FROM Movie;
SELECT * FROM Client;
SELECT * FROM Seats;