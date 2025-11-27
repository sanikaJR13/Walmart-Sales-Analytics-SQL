#stores table 
CREATE TABLE stores (
    Store INT PRIMARY KEY,
    Type CHAR(1),
    Size INT
);
# features table 
CREATE TABLE features (
    Store INT,
    Date DATE,
    Temperature DECIMAL(6,2),
    Fuel_Price DECIMAL(6,3),
    MarkDown1 DECIMAL(10,2),
    MarkDown2 DECIMAL(10,2),
    MarkDown3 DECIMAL(10,2),
    MarkDown4 DECIMAL(10,2),
    MarkDown5 DECIMAL(10,2),
    CPI DECIMAL(10,4),
    Unemployment DECIMAL(10,3),
    IsHoliday TINYINT(1),
    PRIMARY KEY (Store, Date),
    FOREIGN KEY (Store) REFERENCES stores(Store)
);
#sales_train table
CREATE TABLE sales_train (
    Store INT,
    Dept INT,
    Date DATE,
    Weekly_Sales DECIMAL(12,2),
    IsHoliday TINYINT(1),
    PRIMARY KEY (Store, Dept, Date),
    FOREIGN KEY (Store) REFERENCES stores(Store)
);
# sales_test
CREATE TABLE sales_test (
    Store INT,
    Dept INT,
    Date DATE,
    IsHoliday TINYINT(1),
    PRIMARY KEY (Store, Dept, Date),
    FOREIGN KEY (Store) REFERENCES stores(Store)
);
