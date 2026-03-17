-- Удаление таблиц, если существуют
DROP TABLE IF EXISTS ProductSales;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Partners;
DROP TABLE IF EXISTS PartnerTypes;

-- 1. Справочник типов партнеров
CREATE TABLE PartnerTypes (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    TypeName TEXT NOT NULL
);

-- 2. Таблица партнеров
CREATE TABLE Partners (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PartnerTypeId INTEGER NOT NULL,
    CompanyName TEXT NOT NULL,
    LegalAddress TEXT,
    INN TEXT,
    DirectorName TEXT,
    Phone TEXT,
    Email TEXT,
    Rating INTEGER NOT NULL DEFAULT 0,
    LogoPath TEXT,
    FOREIGN KEY (PartnerTypeId) REFERENCES PartnerTypes(Id) ON DELETE CASCADE
);

-- 3. Таблица продукции
CREATE TABLE Products (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Article TEXT NOT NULL,
    Name TEXT NOT NULL,
    Description TEXT
);

-- 4. Таблица истории продаж
CREATE TABLE ProductSales (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    PartnerId INTEGER NOT NULL,
    ProductId INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK (Quantity > 0),
    SaleDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (PartnerId) REFERENCES Partners(Id) ON DELETE CASCADE,
    FOREIGN KEY (ProductId) REFERENCES Products(Id) ON DELETE CASCADE
);

-- Добавление начальных данных
INSERT INTO PartnerTypes (TypeName) VALUES 
('ООО'), ('ИП'), ('ЗАО'), ('ПАО');

INSERT INTO Partners (PartnerTypeId, CompanyName, LegalAddress, INN, DirectorName, Phone, Email, Rating) VALUES
(1, 'ООО "Мастер Партнер"', 'г. Москва, ул. Ленина, 1', '7701234567', 'Иванов И.И.', '+7(495)123-45-67', 'info@masterpartner.ru', 95),
(2, 'ИП Петров А.А.', 'г. Москва, ул. Гагарина, 10', '7702345678', 'Петров А.А.', '+7(495)234-56-78', 'petrov@mail.ru', 80);

INSERT INTO Products (Article, Name, Description) VALUES
('LAM-001', 'Ламинат Дуб', 'Ламинат 32 класс, дуб'),
('LAM-002', 'Ламинат Сосна', 'Ламинат 32 класс, сосна'),
('PARK-001', 'Паркетная доска', 'Дубовая паркетная доска');

INSERT INTO ProductSales (PartnerId, ProductId, Quantity, Price) VALUES
(1, 1, 10, 1200.00),
(1, 2, 5, 1500.00),
(2, 3, 3, 2500.00);