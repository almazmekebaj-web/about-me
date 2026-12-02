Тақырып Б

Тақырып А

Almazzz
Сәлем! Бұл жолды Бекжан қосты.

# Жасанды интеллект арқылы автокөліктерді қысқа мерзімді жалға алу және броньдау мобильді қосымшасы

Дипломдық жобаның моделі: DFD, ERD, SQL (лабораториялық жұмыс 13).

## Структура

| Файл | Мазмұны |
|---|---|
| `docs/analysis/dfd-context.drawio` | Контекстік DFD (жүйе, сыртқы субъектілер, ағындар) |
| `docs/analysis/dfd-level0.drawio` | DFD 0-деңгей: процестер 1.0–5.0, деректер қоймалары D1–D5 |
| `docs/analysis/dfd-level1.drawio` | DFD 1-деңгей: 2.0 процесінің декомпозициясы (2.1, 2.2, 2.3) |
| `docs/database/erd.drawio` | ER-диаграмма (7 кесте, PK/FK, кардинальділік) |
| `docs/database/schema.sql` | PostgreSQL: CREATE TABLE (PRIMARY KEY, FOREIGN KEY, NOT NULL) |
| `docs/database/seed.sql` | Әр кестеге 3–5 жол (INSERT) |
| `docs/database/queries.sql` | 3 JOIN бар сұраныс және GROUP BY сұранысы |
| `docs/database/query-results.md` | Сұраныстар нәтижесі |

## DFD → ERD сәйкестігі

| DFD деректер қоймасы | ERD кестелері |
|---|---|
| D1 Пользователи | `users` |
| D2 Автомобили | `cars`, `car_categories` |
| D3 Бронирования | `bookings` |
| D4 Платежи | `payments` |
| D5 Поисковые запросы | `search_queries`, `ai_recommendations` |

## ERD негізгі шешімдері

- **1:N:** `car_categories`→`cars`, `users`→`bookings`, `cars`→`bookings`, `bookings`→`payments`, `users`→`search_queries`, `search_queries`→`ai_recommendations`.
- **M:N:** `search_queries` ↔ `cars` байланысы `ai_recommendations` аралық (junction) кестесі арқылы шешілген; құрамдас PK `(query_id, car_id)`.
- **3NF:** категория атауы бөлек `car_categories` кестесінде, `cars` ішінде қайталанбайды. `bookings.price_per_day_snapshot` — брондау кезіндегі бағаның тарихи көшірмесі (бағаның өзгеруінен қорғайды); `total_price` сақталмайды, ол есептеледі, сондықтан транзитивті тәуелділік жоқ.

## Сұраныстар

1. **JOIN (3 кесте және одан көп):** бронь тізімі клиент, көлік және категория атауымен.
2. **GROUP BY:** категория бойынша брондау саны және төленген платежлер бойынша түсім (`FILTER (WHERE status = 'paid')`).

Нәтижелер: [query-results.md](docs/database/query-results.md).

## Тексеру

Схема, тестілік деректер және сұраныстар DB Fiddle-да (PostgreSQL 18) қатесіз орындалды; жоғарыдағы нәтижелер осы орындаудан алынған.
Әлі орындалмаған: `query-results.png` скриншоты (қолмен сақтау керек).
