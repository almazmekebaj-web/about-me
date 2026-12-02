-- Схема БД: мобильное приложение краткосрочной аренды и бронирования автомобилей с AI-подбором
-- СУБД: PostgreSQL 14+
-- Соответствует ERD (erd.drawio) и DFD level 0 / level 1.

DROP TABLE IF EXISTS ai_recommendations;
DROP TABLE IF EXISTS search_queries;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS car_categories;
DROP TABLE IF EXISTS users;

-- Пользователи (клиенты приложения)
CREATE TABLE users (
    user_id                  SERIAL PRIMARY KEY,
    full_name                VARCHAR(120) NOT NULL,
    email                    VARCHAR(255) NOT NULL UNIQUE,
    phone                    VARCHAR(20),
    driver_license_no        VARCHAR(50)  NOT NULL UNIQUE,
    driver_license_expires   DATE         NOT NULL,
    created_at               TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (email LIKE '%@%')
);

-- Категории автомобилей (эконом, комфорт, бизнес, внедорожник)
CREATE TABLE car_categories (
    category_id      SERIAL PRIMARY KEY,
    name             VARCHAR(50) NOT NULL UNIQUE,
    min_driver_age   INTEGER     NOT NULL DEFAULT 21 CHECK (min_driver_age >= 18)
);

-- Автомобили автопарка
CREATE TABLE cars (
    car_id          SERIAL PRIMARY KEY,
    category_id     INTEGER      NOT NULL REFERENCES car_categories (category_id),
    plate_number    VARCHAR(15)  NOT NULL UNIQUE,
    brand           VARCHAR(50)  NOT NULL,
    model           VARCHAR(50)  NOT NULL,
    year            INTEGER      NOT NULL CHECK (year BETWEEN 1990 AND 2100),
    price_per_day   NUMERIC(10,2) NOT NULL CHECK (price_per_day > 0),
    status          VARCHAR(20)  NOT NULL DEFAULT 'available'
                    CHECK (status IN ('available', 'rented', 'maintenance')),
    mileage         INTEGER      NOT NULL DEFAULT 0 CHECK (mileage >= 0)
);

-- Бронирования: связывают клиента и автомобиль на период
CREATE TABLE bookings (
    booking_id                 SERIAL PRIMARY KEY,
    user_id                    INTEGER       NOT NULL REFERENCES users (user_id),
    car_id                     INTEGER       NOT NULL REFERENCES cars (car_id),
    start_date                 DATE          NOT NULL,
    end_date                   DATE          NOT NULL,
    price_per_day_snapshot     NUMERIC(10,2) NOT NULL CHECK (price_per_day_snapshot > 0),
    status                     VARCHAR(20)   NOT NULL DEFAULT 'pending'
                               CHECK (status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    created_at                 TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (end_date > start_date)
);

-- Платежи по бронированию (одна бронь может иметь несколько платежей: залог и остаток)
CREATE TABLE payments (
    payment_id   SERIAL PRIMARY KEY,
    booking_id   INTEGER       NOT NULL REFERENCES bookings (booking_id),
    amount       NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    method       VARCHAR(20)   NOT NULL CHECK (method IN ('card', 'cash')),
    status       VARCHAR(20)   NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'paid', 'refunded', 'failed')),
    paid_at      TIMESTAMP
);

-- Поисковые запросы клиентов в AI-модуле подбора
CREATE TABLE search_queries (
    query_id     SERIAL PRIMARY KEY,
    user_id      INTEGER       NOT NULL REFERENCES users (user_id),
    date_from    DATE          NOT NULL,
    date_to      DATE          NOT NULL,
    max_price    NUMERIC(10,2),
    created_at   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (date_to > date_from)
);

-- Результаты AI-подбора: связь M:N между поисковыми запросами и автомобилями
CREATE TABLE ai_recommendations (
    query_id         INTEGER       NOT NULL REFERENCES search_queries (query_id) ON DELETE CASCADE,
    car_id           INTEGER       NOT NULL REFERENCES cars (car_id),
    score            NUMERIC(5,4)  NOT NULL CHECK (score BETWEEN 0 AND 1),
    rank_position    INTEGER       NOT NULL CHECK (rank_position >= 1),
    PRIMARY KEY (query_id, car_id)
);
