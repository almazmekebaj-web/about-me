# Результаты запросов (PostgreSQL 18, DB Fiddle)

Проверено на https://www.db-fiddle.com/ (Database: PostgreSQL v18).
Схема: `schema.sql`, тестовые данные: `seed.sql`, запросы: `queries.sql`.

## Запрос 1 — JOIN трёх таблиц (+ категория, 3 JOIN)

| booking_id | full_name        | brand | model              | category     | start_date | end_date   | status    |
|-----------:|------------------|-------|--------------------|--------------|------------|------------|-----------|
| 3          | Ержан Бекмуратов | Toyota| Camry              | Комфорт      | 2026-11-20 | 2026-11-25 | completed |
| 1          | Айдар Нуров      | Kia   | Rio                | Эконом       | 2026-12-01 | 2026-12-05 | confirmed |
| 2          | Мадина Сағындық  | Hyundai| Accent            | Эконом       | 2026-12-10 | 2026-12-12 | pending   |
| 4          | Алина Касымова   | Toyota| Land Cruiser Prado | Внедорожник  | 2026-12-15 | 2026-12-20 | confirmed |

## Запрос 2 — GROUP BY с агрегатами

| category    | bookings_count | revenue    |
|-------------|---------------:|-----------:|
| Комфорт     | 1              | 110000.00  |
| Внедорожник | 1              | 76000.00   |
| Эконом      | 2              | 20000.00   |

> Скриншот результатов из DB Fiddle для сдачи нужно сохранить вручную как `docs/database/query-results.png`.
