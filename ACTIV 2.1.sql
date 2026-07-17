DROP DATABASE IF EXISTS ecommerce_infotep;
CREATE DATABASE ecommerce_infotep;
USE ecommerce_infotep;
-- =========================
-- TABLAS
-- =========================
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(25),
    city VARCHAR(60),
    created_at DATE NOT NULL
);
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    brand VARCHAR(60) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    rating DECIMAL(3, 2) NOT NULL,
    created_at DATE NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('PENDING', 'PAID', 'CANCELLED', 'REFUNDED') NOT NULL,
    shipping_cost DECIMAL(10, 2) NOT NULL DEFAULT 0,
    discount DECIMAL(10, 2) NOT NULL DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
-- =========================
-- DATOS: CATEGORIAS
-- =========================
INSERT INTO categories (name)
VALUES ('Tecnologia'),
    ('Hogar'),
    ('Ferreteria'),
    ('Agro'),
    ('Ropa'),
    ('Salud'),
    ('Accesorios');
-- =========================
-- DATOS: CLIENTES (18)
-- =========================
INSERT INTO customers (
        first_name,
        last_name,
        email,
        phone,
        city,
        created_at
    )
VALUES (
        'Frederick',
        'Penalo',
        'frederick@mail.com',
        '809-111-2222',
        'Santo Domingo',
        '2025-01-10'
    ),
    (
        'Ana',
        'Gomez',
        'ana.gomez@mail.com',
        '829-100-0001',
        'Santiago',
        '2024-11-02'
    ),
    (
        'Luis',
        'Perez',
        'luis.perez@mail.com',
        '849-200-3004',
        'La Vega',
        '2024-07-14'
    ),
    (
        'Maria',
        'Lopez',
        'maria.lopez@mail.com',
        '809-555-1212',
        'Santo Domingo',
        '2025-03-22'
    ),
    (
        'Carlos',
        'Diaz',
        'carlos.diaz@mail.com',
        '829-900-4321',
        'San Cristobal',
        '2024-05-19'
    ),
    (
        'Laura',
        'Reyes',
        'laura.reyes@mail.com',
        '849-444-8888',
        'Higüey',
        '2025-02-01'
    ),
    (
        'Pedro',
        'Ramirez',
        'pedro.ramirez@mail.com',
        '809-777-7777',
        'Santo Domingo',
        '2024-09-10'
    ),
    (
        'Sofia',
        'Martinez',
        'sofia.m@mail.com',
        '829-333-2222',
        'Puerto Plata',
        '2025-01-30'
    ),
    (
        'Jose',
        'Santos',
        'jose.s@mail.com',
        '809-888-9999',
        'Bani',
        '2024-12-20'
    ),
    (
        'Elena',
        'Castro',
        'elena.c@mail.com',
        '849-111-9999',
        'Santiago',
        '2025-04-18'
    ),
    (
        'Miguel',
        'Nunez',
        'miguel.n@mail.com',
        '829-112-2233',
        'Santo Domingo',
        '2024-08-01'
    ),
    (
        'Paola',
        'Jimenez',
        'paola.j@mail.com',
        '809-100-2222',
        'La Romana',
        '2025-05-02'
    ),
    (
        'Juan',
        'Tejada',
        'juan.t@mail.com',
        '849-222-1111',
        'Santiago',
        '2024-06-11'
    ),
    (
        'Diana',
        'Vargas',
        'diana.v@mail.com',
        '829-222-9999',
        'Bani',
        '2025-02-17'
    ),
    (
        'Rafael',
        'Matos',
        'rafa.m@mail.com',
        '809-404-5050',
        'San Pedro',
        '2024-10-05'
    ),
    (
        'Karla',
        'Pena',
        'karla.p@mail.com',
        '849-303-3030',
        'Santo Domingo',
        '2025-06-01'
    ),
    (
        'Angel',
        'Suarez',
        'angel.s@mail.com',
        '829-808-9090',
        'Higüey',
        '2024-12-01'
    ),
    (
        'Yasmin',
        'Torres',
        'yasmin.t@mail.com',
        '809-909-0808',
        'Puerto Plata',
        '2025-03-09'
    );
-- =========================
-- DATOS: PRODUCTOS (35)
-- =========================
INSERT INTO products (
        category_id,
        sku,
        name,
        brand,
        price,
        stock,
        rating,
        created_at
    )
VALUES -- Tecnologia (1)
    (
        1,
        'TEC-001',
        'Mouse Inalambrico M120',
        'LogiTech',
        12.99,
        120,
        4.40,
        '2024-10-01'
    ),
    (
        1,
        'TEC-002',
        'Teclado Mecanico K550',
        'Redragon',
        49.50,
        60,
        4.60,
        '2024-09-12'
    ),
    (
        1,
        'TEC-003',
        'Monitor 27 pulgadas QHD',
        'AOC',
        229.99,
        18,
        4.70,
        '2025-01-05'
    ),
    (
        1,
        'TEC-004',
        'SSD NVMe 1TB',
        'Kingston',
        74.99,
        45,
        4.50,
        '2025-02-10'
    ),
    (
        1,
        'TEC-005',
        'Router WiFi 6 AX1800',
        'TP-Link',
        69.00,
        30,
        4.30,
        '2024-08-15'
    ),
    (
        1,
        'TEC-006',
        'Memoria RAM 32GB DDR4',
        'Corsair',
        79.99,
        25,
        4.60,
        '2025-03-14'
    ),
    (
        1,
        'TEC-007',
        'Webcam Full HD',
        'LogiTech',
        39.99,
        40,
        4.20,
        '2024-07-28'
    ),
    -- Hogar (2)
    (
        2,
        'HOG-001',
        'Aspiradora Compacta',
        'Xiaomi',
        89.99,
        25,
        4.20,
        '2024-06-09'
    ),
    (
        2,
        'HOG-002',
        'Juego de Sabanas Queen',
        'ComfortHome',
        35.00,
        80,
        4.10,
        '2024-12-01'
    ),
    (
        2,
        'HOG-003',
        'Licuadora 600W',
        'Oster',
        55.49,
        40,
        4.30,
        '2024-05-21'
    ),
    (
        2,
        'HOG-004',
        'Freidora de Aire 4L',
        'Instant',
        99.00,
        28,
        4.50,
        '2025-04-02'
    ),
    (
        2,
        'HOG-005',
        'Set de Ollas 8 piezas',
        'Tramontina',
        120.00,
        12,
        4.60,
        '2024-11-10'
    ),
    -- Ferreteria (3)
    (
        3,
        'FER-001',
        'Taladro Percutor 650W',
        'Bosch',
        79.99,
        22,
        4.60,
        '2024-07-03'
    ),
    (
        3,
        'FER-002',
        'Caja de Tornillos Mixtos 300pcs',
        'FixPro',
        14.50,
        150,
        4.00,
        '2024-03-10'
    ),
    (
        3,
        'FER-003',
        'Martillo 16oz',
        'Truper',
        9.99,
        90,
        4.10,
        '2024-04-25'
    ),
    (
        3,
        'FER-004',
        'Juego de Destornilladores 12pcs',
        'Stanley',
        19.99,
        65,
        4.30,
        '2024-09-19'
    ),
    (
        3,
        'FER-005',
        'Cinta Metrica 5m',
        'Truper',
        5.75,
        200,
        4.20,
        '2025-01-11'
    ),
    -- Agro (4)
    (
        4,
        'AGR-001',
        'Fertilizante NPK 20-20-20 1kg',
        'AgroPlus',
        6.75,
        200,
        4.40,
        '2025-03-01'
    ),
    (
        4,
        'AGR-002',
        'Semillas de Chinola (maracuya)',
        'CampoFertil',
        3.25,
        300,
        4.20,
        '2024-09-01'
    ),
    (
        4,
        'AGR-003',
        'Manguera Riego 30m',
        'AgroPlus',
        18.90,
        55,
        4.10,
        '2024-11-18'
    ),
    (
        4,
        'AGR-004',
        'Bomba de Agua 1HP',
        'HydroMax',
        155.00,
        10,
        4.30,
        '2025-05-20'
    ),
    (
        4,
        'AGR-005',
        'Fungicida Organico 500ml',
        'BioCrop',
        11.50,
        70,
        4.00,
        '2024-10-30'
    ),
    -- Ropa (5)
    (
        5,
        'ROP-001',
        'Camiseta Deportiva',
        'Nike',
        25.00,
        70,
        4.50,
        '2024-10-20'
    ),
    (
        5,
        'ROP-002',
        'Pantalon Jeans Slim',
        'Levis',
        45.00,
        35,
        4.30,
        '2024-08-02'
    ),
    (
        5,
        'ROP-003',
        'Chaqueta Impermeable',
        'Columbia',
        88.00,
        15,
        4.60,
        '2025-01-22'
    ),
    (
        5,
        'ROP-004',
        'Gorra Casual',
        'Adidas',
        18.00,
        90,
        4.20,
        '2024-06-18'
    ),
    (
        5,
        'ROP-005',
        'Tenis Running',
        'Asics',
        110.00,
        20,
        4.70,
        '2025-02-08'
    ),
    -- Salud (6)
    (
        6,
        'SAL-001',
        'Proteina Whey 2lb',
        'Optimum',
        45.00,
        40,
        4.60,
        '2024-12-12'
    ),
    (
        6,
        'SAL-002',
        'Multivitaminico 60 tabs',
        'Centrum',
        16.99,
        85,
        4.40,
        '2024-09-07'
    ),
    (
        6,
        'SAL-003',
        'Banda Elasticas Fitness',
        'FitPro',
        9.50,
        120,
        4.10,
        '2025-04-15'
    ),
    (
        6,
        'SAL-004',
        'Termometro Digital',
        'Omron',
        12.00,
        60,
        4.20,
        '2024-05-05'
    ),
    -- Accesorios (7)
    (
        7,
        'ACC-001',
        'Cable USB-C 2m',
        'Anker',
        11.99,
        130,
        4.50,
        '2024-08-22'
    ),
    (
        7,
        'ACC-002',
        'Power Bank 20000mAh',
        'Baseus',
        29.99,
        55,
        4.40,
        '2025-03-29'
    ),
    (
        7,
        'ACC-003',
        'Soporte para Celular Auto',
        'Ugreen',
        9.99,
        150,
        4.20,
        '2024-12-28'
    ),
    (
        7,
        'ACC-004',
        'Audifonos Bluetooth',
        'Soundcore',
        59.00,
        35,
        4.30,
        '2025-05-01'
    );
-- =========================
-- DATOS: ORDENES (26)
-- =========================
INSERT INTO orders (
        customer_id,
        order_date,
        status,
        shipping_cost,
        discount
    )
VALUES (1, '2025-05-01', 'PAID', 4.99, 0.00),
    (2, '2025-05-03', 'PAID', 6.50, 5.00),
    (3, '2025-05-05', 'PENDING', 4.99, 0.00),
    (4, '2025-05-10', 'PAID', 3.99, 2.50),
    (5, '2025-05-10', 'CANCELLED', 0.00, 0.00),
    (6, '2025-05-12', 'PAID', 5.99, 0.00),
    (7, '2025-05-13', 'REFUNDED', 4.99, 0.00),
    (8, '2025-05-14', 'PAID', 6.99, 10.00),
    (9, '2025-05-15', 'PAID', 4.99, 0.00),
    (10, '2025-05-16', 'PAID', 5.50, 1.00),
    (11, '2025-05-18', 'PAID', 3.99, 0.00),
    (12, '2025-05-20', 'PENDING', 5.99, 0.00),
    (13, '2025-05-22', 'PAID', 4.99, 2.00),
    (14, '2025-05-23', 'PAID', 6.50, 0.00),
    (15, '2025-05-25', 'CANCELLED', 0.00, 0.00),
    (16, '2025-05-26', 'PAID', 3.99, 4.00),
    (17, '2025-05-27', 'PAID', 5.99, 0.00),
    (18, '2025-05-28', 'REFUNDED', 4.99, 0.00),
    (1, '2025-06-02', 'PAID', 4.99, 3.00),
    (2, '2025-06-03', 'PAID', 6.50, 0.00),
    (4, '2025-06-04', 'PENDING', 3.99, 0.00),
    (6, '2025-06-05', 'PAID', 5.99, 0.00),
    (8, '2025-06-06', 'PAID', 6.99, 5.00),
    (9, '2025-06-07', 'PAID', 4.99, 0.00),
    (10, '2025-06-08', 'PAID', 5.50, 2.00),
    (12, '2025-06-09', 'PAID', 5.99, 0.00);
-- =========================
-- DATOS: ITEMS (muchos)
-- Nota: unit_price se guarda “al momento de compra”
-- =========================
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 2, 12.99),
    (1, 4, 1, 74.99),
    (1, 33, 1, 29.99),
    (2, 2, 1, 49.50),
    (2, 10, 2, 14.50),
    (2, 31, 1, 16.99),
    (3, 3, 1, 229.99),
    (4, 12, 5, 6.75),
    (4, 14, 1, 18.90),
    (4, 28, 1, 45.00),
    (5, 9, 1, 79.99),
    (6, 6, 1, 89.99),
    (6, 7, 2, 35.00),
    (6, 30, 2, 9.50),
    (7, 5, 1, 69.00),
    (7, 1, 1, 12.99),
    (8, 15, 2, 25.00),
    (8, 17, 1, 88.00),
    (8, 32, 1, 11.99),
    (9, 11, 2, 9.99),
    (9, 10, 1, 14.50),
    (9, 34, 1, 9.99),
    (10, 8, 1, 55.49),
    (10, 13, 3, 3.25),
    (10, 29, 1, 16.99),
    (11, 4, 1, 74.99),
    (11, 2, 1, 49.50),
    (11, 25, 1, 18.00),
    (12, 3, 1, 229.99),
    (12, 1, 1, 12.99),
    (13, 14, 2, 18.90),
    (13, 12, 2, 6.75),
    (13, 22, 1, 155.00),
    (14, 9, 1, 79.99),
    (14, 16, 1, 45.00),
    (14, 35, 1, 59.00),
    (15, 20, 2, 11.50),
    (16, 27, 1, 110.00),
    (16, 30, 2, 9.50),
    (17, 21, 1, 155.00),
    (17, 19, 2, 5.75),
    (18, 33, 1, 29.99),
    (18, 32, 2, 11.99),
    (19, 6, 1, 79.99),
    (19, 31, 2, 16.99),
    (20, 3, 1, 229.99),
    (20, 35, 1, 59.00),
    (21, 14, 1, 18.90),
    (21, 12, 3, 6.75),
    (22, 9, 1, 79.99),
    (22, 11, 1, 9.99),
    (22, 34, 2, 9.99),
    (23, 17, 1, 88.00),
    (23, 25, 1, 18.00),
    (23, 33, 1, 29.99),
    (24, 28, 2, 45.00),
    (24, 8, 1, 55.49),
    (25, 2, 1, 49.50),
    (25, 1, 2, 12.99),
    (26, 24, 1, 12.00),
    (26, 23, 2, 11.50),
    (26, 7, 1, 35.00);
    
SELECT p.id, p.name, p.brand
FROM products p
LEFT JOIN order_items oi
ON p.id = oi.product_id
WHERE oi.product_id IS NULL;

SELECT c.id, c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

SELECT
    c.name AS categoria,
    SUM(oi.quantity * oi.unit_price) AS total_vendido
FROM categories c
JOIN products p
ON c.id = p.category_id
JOIN order_items oi
ON p.id = oi.product_id
JOIN orders o
ON oi.order_id = o.id
WHERE o.status = 'PAID'
GROUP BY c.name;

SELECT
    p.brand AS marca,
    SUM(oi.quantity * oi.unit_price) AS ingresos
FROM products p
JOIN order_items oi
ON p.id = oi.product_id
JOIN orders o
ON oi.order_id = o.id
WHERE o.status = 'PAID'
GROUP BY p.brand
ORDER BY ingresos DESC;

SELECT
    c.first_name,
    c.last_name,
    COUNT(o.id) AS total_ordenes
FROM customers c
JOIN orders o
ON c.id = o.customer_id
WHERE o.status = 'PAID'
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_ordenes DESC
LIMIT 3;