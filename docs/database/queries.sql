-- Запрос 1: JOIN трёх и более таблиц
-- Список бронирований с клиентом, автомобилем и категорией
SELECT b.booking_id,
       u.full_name,
       c.brand,
       c.model,
       cc.name AS category,
       b.start_date,
       b.end_date,
       b.status
FROM bookings b
JOIN users u          ON u.user_id = b.user_id
JOIN cars c           ON c.car_id = b.car_id
JOIN car_categories cc ON cc.category_id = c.category_id
ORDER BY b.start_date;

-- Запрос 2: GROUP BY с агрегатными функциями
-- Количество бронирований и выручка (только оплаченные платежи) по категориям
SELECT cc.name AS category,
       COUNT(DISTINCT b.booking_id)                                   AS bookings_count,
       COALESCE(SUM(p.amount) FILTER (WHERE p.status = 'paid'), 0)    AS revenue
FROM car_categories cc
JOIN cars c       ON c.category_id = cc.category_id
JOIN bookings b   ON b.car_id = c.car_id
LEFT JOIN payments p ON p.booking_id = b.booking_id
GROUP BY cc.name
ORDER BY revenue DESC;
