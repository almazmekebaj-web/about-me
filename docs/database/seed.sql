-- Тестовые данные (3-5 строк в каждой таблице)

INSERT INTO car_categories (name, min_driver_age) VALUES
    ('Эконом', 21),
    ('Комфорт', 23),
    ('Бизнес', 25),
    ('Внедорожник', 25);

INSERT INTO users (full_name, email, phone, driver_license_no, driver_license_expires) VALUES
    ('Айдар Нуров',      'aidar@example.com',  '+77010000001', 'KZ-100001', '2029-05-10'),
    ('Мадина Сағындық',  'madina@example.com', '+77010000002', 'KZ-100002', '2028-11-02'),
    ('Ержан Бекмуратов', 'erzhan@example.com', '+77010000003', 'KZ-100003', '2027-03-15'),
    ('Алина Касымова',   'alina@example.com',  '+77010000004', 'KZ-100004', '2030-07-21');

INSERT INTO cars (category_id, plate_number, brand, model, year, price_per_day, status, mileage) VALUES
    (1, '001 AAA 02', 'Hyundai', 'Accent',   2019, 12000.00, 'available',   85000),
    (1, '002 BBB 02', 'Kia',     'Rio',      2020, 11000.00, 'rented',     60000),
    (2, '003 CCC 02', 'Toyota',  'Camry',    2021, 22000.00, 'available',  40000),
    (3, '004 DDD 02', 'Mercedes','E-Class',  2022, 45000.00, 'maintenance',25000),
    (4, '005 EEE 02', 'Toyota',  'Land Cruiser Prado', 2020, 38000.00, 'available', 70000);

INSERT INTO bookings (user_id, car_id, start_date, end_date, price_per_day_snapshot, status) VALUES
    (1, 2, '2026-12-01', '2026-12-05', 11000.00, 'confirmed'),
    (2, 1, '2026-12-10', '2026-12-12', 12000.00, 'pending'),
    (3, 3, '2026-11-20', '2026-11-25', 22000.00, 'completed'),
    (4, 5, '2026-12-15', '2026-12-20', 38000.00, 'confirmed');

INSERT INTO payments (booking_id, amount, method, status, paid_at) VALUES
    (1, 20000.00, 'card', 'paid',    '2026-11-30 12:00:00'),
    (1, 35000.00, 'card', 'pending', NULL),
    (3, 110000.00,'card', 'paid',    '2026-11-19 18:30:00'),
    (4, 76000.00, 'cash', 'paid',    '2026-12-01 10:15:00');

INSERT INTO search_queries (user_id, date_from, date_to, max_price) VALUES
    (1, '2026-12-01', '2026-12-05', 15000.00),
    (2, '2026-12-10', '2026-12-12', 20000.00),
    (4, '2026-12-15', '2026-12-20', 50000.00);

INSERT INTO ai_recommendations (query_id, car_id, score, rank_position) VALUES
    (1, 2, 0.9312, 1),
    (1, 1, 0.8740, 2),
    (2, 1, 0.9105, 1),
    (2, 3, 0.7620, 2),
    (3, 5, 0.9580, 1);
