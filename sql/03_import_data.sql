# creating raw table of 
CREATE TABLE raw_features (
    Store VARCHAR(10),
    Date VARCHAR(20),
    Temperature VARCHAR(20),
    Fuel_Price VARCHAR(20),
    MarkDown1 VARCHAR(20),
    MarkDown2 VARCHAR(20),
    MarkDown3 VARCHAR(20),
    MarkDown4 VARCHAR(20),
    MarkDown5 VARCHAR(20),
    CPI VARCHAR(20),
    Unemployment VARCHAR(20),
    IsHoliday VARCHAR(10)
);

CREATE TABLE raw_stores (
    Store VARCHAR(10),
    Type VARCHAR(10),
    Size VARCHAR(20)
);

CREATE TABLE raw_train (
    Store VARCHAR(10),
    Dept VARCHAR(10),
    Date VARCHAR(20),
    Weekly_Sales VARCHAR(20),
    IsHoliday VARCHAR(10)
);

CREATE TABLE raw_test (
    Store VARCHAR(10),
    Dept VARCHAR(10),
    Date VARCHAR(20),
    IsHoliday VARCHAR(10)
);

# Enable LOAD DATA INFILE in MySQL
SHOW VARIABLES LIKE 'local_infile';

#Import stores.csv
LOAD DATA LOCAL INFILE 'D:/walmart/stores.csv'
INTO TABLE raw_stores
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Store, Type, Size);

#Import features.csv → raw_features
LOAD DATA LOCAL INFILE 'D:/walmart/features.csv'
INTO TABLE raw_features
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Store, Date, Temperature, Fuel_Price,
 MarkDown1, MarkDown2, MarkDown3, MarkDown4, MarkDown5,
 CPI, Unemployment, IsHoliday);


#Import train.csv → raw_train
LOAD DATA LOCAL INFILE 'D:/walmart/train.csv'
INTO TABLE raw_train
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Store, Dept, Date, Weekly_Sales, IsHoliday);

#Import test.csv → raw_test

LOAD DATA LOCAL INFILE 'D:/walmart/test.csv'
INTO TABLE raw_test
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Store, Dept, Date, IsHoliday);

SELECT COUNT(*) FROM raw_features;
SELECT COUNT(*) FROM raw_train;
SELECT COUNT(*) FROM raw_test;

#Insert into stores table from raw to main tables 
INSERT INTO stores (Store, Type, Size)
SELECT
    CAST(Store AS UNSIGNED),
    Type,
    CAST(Size AS UNSIGNED)
FROM raw_stores;

select count(*) from stores;
#clear the features table,
Drop TABLE features;

#Insert into features table from raw to main 
INSERT INTO features (
    Store, Date, Temperature, Fuel_Price, 
    MarkDown1, MarkDown2, MarkDown3, MarkDown4, MarkDown5, 
    CPI, Unemployment, IsHoliday
)
SELECT
    CAST(Store AS UNSIGNED),
    STR_TO_DATE(Date, '%d-%m-%Y'),
    NULLIF(Temperature, ''),
    NULLIF(Fuel_Price, ''),

    NULLIF(NULLIF(MarkDown1, 'NA'), ''),
    NULLIF(NULLIF(MarkDown2, 'NA'), ''),
    NULLIF(NULLIF(MarkDown3, 'NA'), ''),
    NULLIF(NULLIF(MarkDown4, 'NA'), ''),
    NULLIF(NULLIF(MarkDown5, 'NA'), ''),

    NULLIF(NULLIF(CPI, 'NA'), ''),
    NULLIF(NULLIF(Unemployment, 'NA'), ''),

    CASE WHEN IsHoliday = 'TRUE' THEN 1 ELSE 0 END
FROM raw_features;
select count(*) from features;

#Insert into sales_train
INSERT INTO sales_train (
    Store, Dept, Date, Weekly_Sales, IsHoliday
)
SELECT
    CAST(Store AS UNSIGNED),
    CAST(Dept AS UNSIGNED),
    STR_TO_DATE(Date, '%d-%m-%Y'),
    CAST(Weekly_Sales AS DECIMAL(12,2)),
    CASE WHEN IsHoliday = 'TRUE' THEN 1 ELSE 0 END
FROM raw_train;
select count(*) from sales_train;
# insert into sales test 

TRUNCATE TABLE sales_test;

INSERT INTO sales_test (
    Store, Dept, Date, IsHoliday
)
SELECT
    CAST(Store AS UNSIGNED),
    CAST(Dept AS UNSIGNED),
    STR_TO_DATE(Date, '%d-%m-%Y'),
    CASE WHEN IsHoliday = 'TRUE' THEN 1 ELSE 0 END
FROM raw_test;

SELECT COUNT(*) FROM sales_test;
