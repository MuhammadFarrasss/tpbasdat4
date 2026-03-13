CREATE TABLE Salesperson (
    Salesperson_ID NUMBER NOT NULL,
    Last_Name      VARCHAR2(50) NOT NULL,
    First_Name     VARCHAR2(50) NOT NULL,

    CONSTRAINT pk_salesperson PRIMARY KEY (Salesperson_ID)
);

CREATE TABLE Customer (
    Customer_ID    NUMBER NOT NULL,
    Last_Name      VARCHAR2(50) NOT NULL,
    First_Name     VARCHAR2(50) NOT NULL,
    Phone_Number   VARCHAR2(20),
    Address        VARCHAR2(100),
    City           VARCHAR2(50),
    State_Province VARCHAR2(50),
    Country        VARCHAR2(50),
    Postal_Code    VARCHAR2(10),

    CONSTRAINT pk_customer PRIMARY KEY (Customer_ID)
);

CREATE TABLE Car (
    Car_ID        NUMBER NOT NULL,
    Serial_Number VARCHAR2(50) NOT NULL,
    Make          VARCHAR2(50) NOT NULL,
    Model         VARCHAR2(50) NOT NULL,
    Colour        VARCHAR2(30),
    Year          NUMBER(4),
    Car_For_Sale  CHAR(1) DEFAULT 'Y',

    CONSTRAINT pk_car PRIMARY KEY (Car_ID),
    CONSTRAINT uq_car_serial UNIQUE (Serial_Number),
    CONSTRAINT chk_car_sale CHECK (Car_For_Sale IN ('Y','N'))
);

CREATE TABLE Mechanic (
    Mechanic_ID NUMBER NOT NULL,
    Last_Name   VARCHAR2(50) NOT NULL,
    First_Name  VARCHAR2(50) NOT NULL,

    CONSTRAINT pk_mechanic PRIMARY KEY (Mechanic_ID)
);

CREATE TABLE Service (
    Service_ID   NUMBER NOT NULL,
    Service_Name VARCHAR2(100) NOT NULL,
    Hourly_Rate  NUMBER(10,2) NOT NULL,

    CONSTRAINT pk_service PRIMARY KEY (Service_ID)
);

CREATE TABLE Parts (
    Parts_ID       NUMBER NOT NULL,
    Part_Number    VARCHAR2(50) NOT NULL,
    Description    VARCHAR2(200),
    Purchase_Price NUMBER(10,2),
    Retail_Price   NUMBER(10,2),

    CONSTRAINT pk_parts PRIMARY KEY (Parts_ID),
    CONSTRAINT uq_part_number UNIQUE (Part_Number)
);

CREATE TABLE Sales_Invoice (
    Invoice_ID      NUMBER NOT NULL,
    Invoice_Number  VARCHAR2(50) NOT NULL,
    Invoice_Date    DATE NOT NULL,
    Car_ID          NUMBER NOT NULL,
    Customer_ID     NUMBER NOT NULL,
    Salesperson_ID  NUMBER NOT NULL,

    CONSTRAINT pk_sales_invoice PRIMARY KEY (Invoice_ID),
    CONSTRAINT uq_invoice_number UNIQUE (Invoice_Number),
    CONSTRAINT fk_invoice_car FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID),
    CONSTRAINT fk_invoice_customer FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    CONSTRAINT fk_invoice_salesperson FOREIGN KEY (Salesperson_ID) REFERENCES Salesperson(Salesperson_ID)
);

CREATE TABLE Service_Ticket (
    Service_Ticket_ID     NUMBER NOT NULL,
    Service_Ticket_Number VARCHAR2(50) NOT NULL,
    Car_ID                NUMBER NOT NULL,
    Customer_ID           NUMBER NOT NULL,
    Date_Received         DATE NOT NULL,
    Comments              VARCHAR2(200),
    Date_Returned         DATE,

    CONSTRAINT pk_service_ticket PRIMARY KEY (Service_Ticket_ID),
    CONSTRAINT uq_ticket_number UNIQUE (Service_Ticket_Number),
    CONSTRAINT fk_ticket_car FOREIGN KEY (Car_ID) REFERENCES Car(Car_ID),
    CONSTRAINT fk_ticket_customer FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE Service_Mechanic (
    ServiceMechanic_ID NUMBER NOT NULL,
    Service_Ticket_ID  NUMBER NOT NULL,
    Service_ID         NUMBER NOT NULL,
    Mechanic_ID        NUMBER NOT NULL,
    Hours              NUMBER(5,2),
    Service_Comment    VARCHAR2(200),
    Rate               NUMBER(10,2),

    CONSTRAINT pk_service_mechanic PRIMARY KEY (ServiceMechanic_ID),
    CONSTRAINT fk_sm_ticket FOREIGN KEY (Service_Ticket_ID) REFERENCES Service_Ticket(Service_Ticket_ID),
    CONSTRAINT fk_sm_service FOREIGN KEY (Service_ID) REFERENCES Service(Service_ID),
    CONSTRAINT fk_sm_mechanic FOREIGN KEY (Mechanic_ID) REFERENCES Mechanic(Mechanic_ID)
);

CREATE TABLE service_category (
 category_id NUMBER PRIMARY KEY,
 min_hours NUMBER(5,2),
 max_hours NUMBER(5,2),
 category VARCHAR2(50)
);

CREATE TABLE Parts_Used (
    Parts_Used_ID     NUMBER NOT NULL,
    Parts_ID          NUMBER NOT NULL,
    Service_Ticket_ID NUMBER NOT NULL,
    Number_Used       NUMBER NOT NULL,
    Price             NUMBER(10,2),

    CONSTRAINT pk_parts_used PRIMARY KEY (Parts_Used_ID),
    CONSTRAINT fk_partsused_part FOREIGN KEY (Parts_ID) REFERENCES Parts(Parts_ID),
    CONSTRAINT fk_partsused_ticket FOREIGN KEY (Service_Ticket_ID) REFERENCES Service_Ticket(Service_Ticket_ID)
);

CREATE SEQUENCE seq_customer START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_customer
BEFORE INSERT ON Customer
FOR EACH ROW
WHEN (NEW.Customer_ID IS NULL)
BEGIN
  SELECT seq_customer.NEXTVAL
  INTO :NEW.Customer_ID
  FROM dual;
END;

--DML Car Dealer--
INSERT INTO Salesperson VALUES (1,'Santoso','Budi');
INSERT INTO Salesperson VALUES (2,'Wijaya','Andi');
INSERT INTO Salesperson VALUES (3,'Pratama','Rudi');
INSERT INTO Salesperson VALUES (4,'Saputra','Agus');
INSERT INTO Salesperson VALUES (5,'Gunawan','Dedi');
INSERT INTO Salesperson VALUES (6,'Setiawan','Toni');

INSERT INTO Mechanic VALUES (1,'Yusuf','Rian');
INSERT INTO Mechanic VALUES (2,'Hakim','Fajar');
INSERT INTO Mechanic VALUES (3,'Nugraha','Bayu');
INSERT INTO Mechanic VALUES (4,'Mahendra','Rio');
INSERT INTO Mechanic VALUES (5,'Prakoso','Joko');
INSERT INTO Mechanic VALUES (6,'Sapri','Hendra');

INSERT INTO Service VALUES (1,'Oil Change',25);
INSERT INTO Service VALUES (2,'Brake Replacement',40);
INSERT INTO Service VALUES (3,'Engine Diagnostic',50);
INSERT INTO Service VALUES (4,'Transmission Repair',70);
INSERT INTO Service VALUES (5,'Wheel Alignment',30);
INSERT INTO Service VALUES (6,'Battery Replacement',20);

INSERT INTO Parts VALUES (1,'P001','Oil Filter',5,10);
INSERT INTO Parts VALUES (2,'P002','Brake Pad',15,30);
INSERT INTO Parts VALUES (3,'P003','Spark Plug',4,8);
INSERT INTO Parts VALUES (4,'P004','Car Battery',40,80);
INSERT INTO Parts VALUES (5,'P005','Air Filter',6,12);
INSERT INTO Parts VALUES (6,'P006','Fuel Pump',45,90);
INSERT INTO Parts VALUES (7,'P007','Timing Belt',30,70);
INSERT INTO Parts VALUES (8,'P008','Radiator Hose',12,25);
INSERT INTO Parts VALUES (9,'P009','Alternator',60,120);
INSERT INTO Parts VALUES (10,'P010','Starter Motor',55,110);
INSERT INTO Parts VALUES (11,'P011','Headlight',20,45);
INSERT INTO Parts VALUES (12,'P012','Clutch Plate',35,75);

INSERT INTO Customer VALUES (1,'Tan','Steven','0811111111','Jl Sudirman 1','Jakarta','DKI','Indonesia','10110');
INSERT INTO Customer VALUES (2,'Lim','Kevin','0811111112','Jl Thamrin 5','Jakarta','DKI','Indonesia','10120');
INSERT INTO Customer VALUES (3,'Wijaya','Albert','0811111113','Jl Asia Afrika','Bandung','Jabar','Indonesia','40111');
INSERT INTO Customer VALUES (4,'Gunawan','Andre','0811111114','Jl Diponegoro','Bandung','Jabar','Indonesia','40115');
INSERT INTO Customer VALUES (5,'Susanto','Herman','0811111115','Jl Basuki','Surabaya','Jatim','Indonesia','60221');
INSERT INTO Customer VALUES (6,'Kurniawan','Benny','0811111116','Jl Ahmad Yani','Surabaya','Jatim','Indonesia','60222');
INSERT INTO Customer VALUES (7,'Santoso','David','0811111117','Jl Pemuda','Semarang','Jateng','Indonesia','50121');
INSERT INTO Customer VALUES (8,'Saputra','Felix','0811111118','Jl Malioboro','Yogyakarta','DIY','Indonesia','55121');
INSERT INTO Customer VALUES (9,'Halim','Kevin','0811111119','Jl Gajah Mada','Jakarta','DKI','Indonesia','10130');
INSERT INTO Customer VALUES (10,'Wijaya','Steven','0811111120','Jl Gatot Subroto','Jakarta','DKI','Indonesia','10140');
INSERT INTO Customer VALUES (11,'Setiawan','Rico','0811111121','Jl Sudirman','Bandung','Jabar','Indonesia','40120');
INSERT INTO Customer VALUES (12,'Sutanto','Michael','0811111122','Jl Ahmad Dahlan','Yogyakarta','DIY','Indonesia','55122');
INSERT INTO Customer VALUES (13,'Lie','Daniel','0811111123','Jl Darmo','Surabaya','Jatim','Indonesia','60230');
INSERT INTO Customer VALUES (14,'Tanu','Kevin','0811111124','Jl Imam Bonjol','Medan','Sumut','Indonesia','20111');
INSERT INTO Customer VALUES (15,'Ong','Adrian','0811111125','Jl Asia','Medan','Sumut','Indonesia','20112');

INSERT INTO Car VALUES (1,'VIN001','Toyota','Avanza','Black',2019,'N');
INSERT INTO Car VALUES (2,'VIN002','Toyota','Rush','White',2020,'N');
INSERT INTO Car VALUES (3,'VIN003','Honda','Civic','Red',2021,'N');
INSERT INTO Car VALUES (4,'VIN004','Honda','CRV','Black',2022,'Y');
INSERT INTO Car VALUES (5,'VIN005','Suzuki','Ertiga','Grey',2018,'N');
INSERT INTO Car VALUES (6,'VIN006','Suzuki','XL7','White',2022,'Y');
INSERT INTO Car VALUES (7,'VIN007','Mitsubishi','Xpander','Silver',2021,'N');
INSERT INTO Car VALUES (8,'VIN008','Mitsubishi','Pajero','Black',2020,'Y');
INSERT INTO Car VALUES (9,'VIN009','Toyota','Fortuner','White',2021,'Y');
INSERT INTO Car VALUES (10,'VIN010','Honda','Jazz','Yellow',2017,'N');
INSERT INTO Car VALUES (11,'VIN011','Toyota','Yaris','Blue',2019,'N');
INSERT INTO Car VALUES (12,'VIN012','Suzuki','Baleno','Red',2018,'N');
INSERT INTO Car VALUES (13,'VIN013','Honda','BRV','White',2021,'Y');
INSERT INTO Car VALUES (14,'VIN014','Toyota','Camry','Black',2022,'Y');
INSERT INTO Car VALUES (15,'VIN015','Mitsubishi','Triton','Grey',2020,'Y');
INSERT INTO Car VALUES (16,'VIN016','Toyota','Innova','Silver',2019,'N');
INSERT INTO Car VALUES (17,'VIN017','Honda','Accord','Black',2021,'Y');
INSERT INTO Car VALUES (18,'VIN018','Suzuki','Ignis','Orange',2018,'N');
INSERT INTO Car VALUES (19,'VIN019','Toyota','Corolla','White',2022,'Y');
INSERT INTO Car VALUES (20,'VIN020','Honda','HRV','Grey',2023,'Y');

INSERT INTO Sales_Invoice VALUES (1,'INV001',DATE '2023-01-10',1,1,2);
INSERT INTO Sales_Invoice VALUES (2,'INV002',DATE '2023-02-15',2,3,4);
INSERT INTO Sales_Invoice VALUES (3,'INV003',DATE '2023-03-18',3,5,1);
INSERT INTO Sales_Invoice VALUES (4,'INV004',DATE '2023-04-20',5,6,3);
INSERT INTO Sales_Invoice VALUES (5,'INV005',DATE '2023-05-22',7,2,5);
INSERT INTO Sales_Invoice VALUES (6,'INV006',DATE '2023-06-11',10,4,6);
INSERT INTO Sales_Invoice VALUES (7,'INV007',DATE '2023-07-08',11,7,2);
INSERT INTO Sales_Invoice VALUES (8,'INV008',DATE '2023-08-15',12,8,1);
INSERT INTO Sales_Invoice VALUES (9,'INV009',DATE '2023-09-10',16,9,3);
INSERT INTO Sales_Invoice VALUES (10,'INV010',DATE '2023-10-05',18,10,4);
INSERT INTO Sales_Invoice VALUES (11,'INV011',DATE '2023-11-02',4,11,5);
INSERT INTO Sales_Invoice VALUES (12,'INV012',DATE '2023-12-18',6,12,6);

INSERT INTO Service_Ticket VALUES (1,'ST001',1,1, DATE '2024-01-05','Oil change', DATE '2024-01-05');
INSERT INTO Service_Ticket VALUES (2,'ST002',2,3, DATE '2024-01-07','Brake noise', DATE '2024-01-07');
INSERT INTO Service_Ticket VALUES (3,'ST003',3,5, DATE '2024-01-10','Engine check', DATE '2024-01-11');
INSERT INTO Service_Ticket VALUES (4,'ST004',7,2, DATE '2024-01-12','Wheel alignment', DATE '2024-01-12');
INSERT INTO Service_Ticket VALUES (5,'ST005',5,6, DATE '2024-01-15','Battery issue', DATE '2024-01-15');
INSERT INTO Service_Ticket VALUES (6,'ST006',10,4, DATE '2024-01-17','Oil change', DATE '2024-01-17');
INSERT INTO Service_Ticket VALUES (7,'ST007',11,7, DATE '2024-01-19','Brake replacement', DATE '2024-01-20');
INSERT INTO Service_Ticket VALUES (8,'ST008',12,8, DATE '2024-01-21','Engine diagnostic', DATE '2024-01-22');
INSERT INTO Service_Ticket VALUES (9,'ST009',16,9, DATE '2024-01-23','Battery replacement', DATE '2024-01-23');
INSERT INTO Service_Ticket VALUES (10,'ST010',18,10, DATE '2024-01-24','Oil change', DATE '2024-01-24');
INSERT INTO Service_Ticket VALUES (11,'ST011',4,11, DATE '2024-01-25','Wheel alignment', DATE '2024-01-25');
INSERT INTO Service_Ticket VALUES (12,'ST012',6,12, DATE '2024-01-26','Brake replacement', DATE '2024-01-26');
INSERT INTO Service_Ticket VALUES (13,'ST013',3,5, DATE '2024-02-01','Spark plug replace', DATE '2024-02-01');
INSERT INTO Service_Ticket VALUES (14,'ST014',1,1, DATE '2024-02-05','Air filter replace', DATE '2024-02-05');
INSERT INTO Service_Ticket VALUES (15,'ST015',7,2, DATE '2024-02-10','Oil change', DATE '2024-02-10');

INSERT INTO Service_Mechanic VALUES (1,1,1,1,1.5,'Oil change service',25);
INSERT INTO Service_Mechanic VALUES (2,2,2,2,2,'Brake replacement',40);
INSERT INTO Service_Mechanic VALUES (3,3,3,3,2.5,'Engine diagnostic',50);
INSERT INTO Service_Mechanic VALUES (4,4,5,4,1,'Wheel alignment',30);
INSERT INTO Service_Mechanic VALUES (5,5,6,5,1,'Battery replacement',20);
INSERT INTO Service_Mechanic VALUES (6,6,1,1,1.5,'Routine oil change',25);
INSERT INTO Service_Mechanic VALUES (7,7,2,2,2,'Brake pad replacement',40);
INSERT INTO Service_Mechanic VALUES (8,8,3,3,2,'Engine inspection',50);
INSERT INTO Service_Mechanic VALUES (9,9,6,4,1,'Battery check',20);
INSERT INTO Service_Mechanic VALUES (10,10,1,5,1.5,'Oil change',25);
INSERT INTO Service_Mechanic VALUES (11,11,5,6,1,'Wheel alignment',30);
INSERT INTO Service_Mechanic VALUES (12,12,2,2,2,'Brake replacement',40);
INSERT INTO Service_Mechanic VALUES (13,13,3,3,2,'Spark plug check',50);
INSERT INTO Service_Mechanic VALUES (14,14,1,1,1,'Oil change',25);
INSERT INTO Service_Mechanic VALUES (15,15,1,4,1,'Oil change',25);
INSERT INTO Service_Mechanic VALUES (16,3,4,5,3,'Transmission repair',70);
INSERT INTO Service_Mechanic VALUES (17,4,1,1,1,'Oil service',25);
INSERT INTO Service_Mechanic VALUES (18,7,5,6,1,'Wheel alignment',30);
INSERT INTO Service_Mechanic VALUES (19,8,4,5,3,'Transmission check',70);
INSERT INTO Service_Mechanic VALUES (20,9,6,4,1,'Battery replace',20);
INSERT INTO Service_Mechanic VALUES (21,10,1,2,1,'Oil service',25);
INSERT INTO Service_Mechanic VALUES (22,11,5,3,1,'Wheel alignment',30);
INSERT INTO Service_Mechanic VALUES (23,12,2,4,2,'Brake replacement',40);
INSERT INTO Service_Mechanic VALUES (24,13,3,5,2,'Engine diagnostic',50);
INSERT INTO Service_Mechanic VALUES (25,15,1,6,1,'Oil change',25);

INSERT INTO service_category VALUES (1,0,2,'Service Ringan');
INSERT INTO service_category VALUES (2,2,3,'Service Sedang');
INSERT INTO service_category VALUES (3,3,999,'Service Berat');

INSERT INTO Parts_Used VALUES (1,1,1,1,10);
INSERT INTO Parts_Used VALUES (2,2,2,4,30);
INSERT INTO Parts_Used VALUES (3,3,3,4,8);
INSERT INTO Parts_Used VALUES (4,4,5,1,80);
INSERT INTO Parts_Used VALUES (5,5,14,1,12);
INSERT INTO Parts_Used VALUES (6,1,6,1,10);
INSERT INTO Parts_Used VALUES (7,2,7,4,30);
INSERT INTO Parts_Used VALUES (8,3,13,4,8);
INSERT INTO Parts_Used VALUES (9,4,9,1,80);
INSERT INTO Parts_Used VALUES (10,5,8,1,12);
INSERT INTO Parts_Used VALUES (11,6,3,1,90);
INSERT INTO Parts_Used VALUES (12,7,3,1,70);
INSERT INTO Parts_Used VALUES (13,8,4,2,25);
INSERT INTO Parts_Used VALUES (14,9,8,1,120);
INSERT INTO Parts_Used VALUES (15,10,8,1,110);
INSERT INTO Parts_Used VALUES (16,11,11,2,45);
INSERT INTO Parts_Used VALUES (17,12,12,1,75);
INSERT INTO Parts_Used VALUES (18,3,13,4,8);
INSERT INTO Parts_Used VALUES (19,1,15,1,10);
INSERT INTO Parts_Used VALUES (20,5,14,1,12);
INSERT INTO Parts_Used VALUES (21,2,12,4,30);
INSERT INTO Parts_Used VALUES (22,7,7,1,70);
INSERT INTO Parts_Used VALUES (23,8,4,1,25);
INSERT INTO Parts_Used VALUES (24,6,8,1,90);
INSERT INTO Parts_Used VALUES (25,9,8,1,120);
INSERT INTO Parts_Used VALUES (26,10,3,1,110);
INSERT INTO Parts_Used VALUES (27,11,10,2,45);
INSERT INTO Parts_Used VALUES (28,12,12,1,75);
INSERT INTO Parts_Used VALUES (29,1,10,1,10);
INSERT INTO Parts_Used VALUES (30,3,6,4,8);

SELECT si.invoice_number AS nomor_invoice,
       TO_CHAR(si.invoice_date,'DD Month YYYY') AS tanggal_penjualan,
       INITCAP(c.first_name || ' ' || c.last_name) AS nama_pelanggan,
       car.make || ' ' || car.model AS jenis_kendaraan,
       INITCAP(sp.first_name || ' ' || sp.last_name) AS nama_salesperson
FROM sales_invoice si
JOIN car ON si.car_id = car.car_id
JOIN customer c ON si.customer_id = c.customer_id
JOIN salesperson sp ON si.salesperson_id = sp.salesperson_id
WHERE car.make = '&merek';

SELECT si.invoice_number AS nomor_invoice,
       TO_CHAR(si.invoice_date,'DD Month YYYY') AS tanggal_penjualan,
       INITCAP(c.first_name || ' ' || c.last_name) AS nama_pelanggan,
       car.make || ' ' || car.model AS jenis_kendaraan,
       INITCAP(sp.first_name || ' ' || sp.last_name) AS nama_salesperson
FROM SALES_INVOICE si
JOIN car ON si.car_id = car.car_id
JOIN customer c ON si.customer_id = c.customer_id
JOIN salesperson sp ON si.salesperson_id = sp.salesperson_id
WHERE car.car_id = &car_id;

SELECT INITCAP(m.first_name || ' ' || m.last_name) AS nama_mekanik,
       s.service_name AS jenis_service,
       st.service_ticket_number AS nomor_ticket,
       sm.hours AS jam_kerja,
       sc.category AS kategori_service
FROM Service_Mechanic sm
JOIN Mechanic m 
     ON sm.mechanic_id = m.mechanic_id
JOIN Service s 
     ON sm.service_id = s.service_id
JOIN Service_Ticket st 
     ON sm.service_ticket_id = st.service_ticket_id
JOIN Service_Category sc
     ON sm.hours BETWEEN sc.min_hours AND sc.max_hours;
SELECT table_name FROM user_tables;

SELECT st.service_ticket_number AS nomor_ticket,
       car.make || ' ' || car.model AS kendaraan,
       p.description AS nama_sparepart,
       NVL(pu.number_used,0) AS jumlah_sparepart,
       NVL(pu.price,0) AS harga_sparepart,
       NVL(pu.number_used,0) * NVL(pu.price,0) AS total_biaya
FROM parts_used pu
FULL OUTER JOIN parts p
ON pu.parts_id = p.parts_id
FULL OUTER JOIN service_ticket st
ON pu.service_ticket_id = st.service_ticket_id
LEFT JOIN car
ON st.car_id = car.car_id;

SELECT INITCAP(c.first_name || ' ' || c.last_name) AS nama_pelanggan,
       car.make || ' ' || car.model AS kendaraan,
       st.service_ticket_number AS nomor_ticket,
       TO_CHAR(st.date_received,'DD Month YYYY') AS tanggal_service,
       NVL(st.comments,'Tidak ada komentar') AS komentar
FROM service_ticket st
JOIN customer c ON st.customer_id = c.customer_id
JOIN car ON st.car_id = car.car_id
WHERE st.date_received BETWEEN
TO_DATE('&tgl_awal','DD-MM-YYYY')
AND
TO_DATE('&tgl_akhir','DD-MM-YYYY');

SELECT INITCAP(m.first_name || ' ' || m.last_name) AS nama_mekanik,
       s.service_name AS jenis_service,
       car.make || ' ' || car.model AS kendaraan,
       st.service_ticket_number AS nomor_ticket
FROM service_mechanic sm
JOIN mechanic m ON sm.mechanic_id = m.mechanic_id
JOIN service s ON sm.service_id = s.service_id
JOIN service_ticket st ON sm.service_ticket_id = st.service_ticket_id
JOIN car ON st.car_id = car.car_id
WHERE m.first_name LIKE '&huruf%';

SELECT si.invoice_number AS nomor_invoice,
       INITCAP(c.first_name || ' ' || c.last_name) AS nama_pelanggan,
       car.make || ' ' || car.model AS kendaraan,
       CASE
           WHEN st.service_ticket_number IS NULL THEN 'Belum Service'
           ELSE st.service_ticket_number
       END AS nomor_service_ticket
FROM sales_invoice si
JOIN customer c ON si.customer_id = c.customer_id
JOIN car ON si.car_id = car.car_id
LEFT JOIN service_ticket st
ON car.car_id = st.car_id;

SELECT 'Mobil ' || car.make ||
       ' model ' || car.model ||
       ' diproduksi tahun ' || car.year ||
       ' dimiliki oleh ' || INITCAP(c.first_name || ' ' || c.last_name) ||
       ' dan dibeli pada tanggal ' ||
       TO_CHAR(si.invoice_date,'DD Month YYYY') AS informasi
FROM sales_invoice si
JOIN car ON si.car_id = car.car_id
JOIN customer c ON si.customer_id = c.customer_id
WHERE car.year > &tahun;

UPDATE service
SET hourly_rate = hourly_rate * 1.10
WHERE service_name = '&jenis_service';

SELECT service_name, hourly_rate
FROM service
WHERE service_name = '&jenis_service';

SELECT *
FROM service_ticket
WHERE comments IS NULL
AND date_received < TO_DATE('&tanggal','DD-MM-YYYY');

DELETE FROM service_ticket
WHERE comments IS NULL
AND date_received < TO_DATE('&tanggal','DD-MM-YYYY');

SELECT *
FROM service_ticket
WHERE comments IS NULL
AND date_received < TO_DATE('&tanggal','DD-MM-YYYY');