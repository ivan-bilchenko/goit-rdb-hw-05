-- Домашнє завдання до Теми 5. Вкладені запити. Повторне використання коду
-- Автор: Більченко Іван

USE `hw03`;

-- =============================================================
-- Завдання 1. Вкладений SELECT у списку колонок
-- Для кожного рядка order_details вивести усі його поля і customer_id
-- з відповідного рядка таблиці orders.
-- =============================================================

SELECT
    od.*,
    (
        SELECT o.customer_id
        FROM orders AS o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM order_details AS od;


-- =============================================================
-- Завдання 2. Вкладений SELECT у WHERE
-- Вивести рядки order_details, у яких відповідне замовлення
-- має shipper_id = 3.
-- =============================================================

SELECT *
FROM order_details
WHERE order_id IN (
    SELECT o.id
    FROM orders AS o
    WHERE o.shipper_id = 3
);


-- =============================================================
-- Завдання 3. Вкладений SELECT у FROM
-- Середнє значення quantity за order_id серед рядків з quantity > 10.
-- =============================================================

SELECT
    filtered.order_id,
    AVG(filtered.quantity) AS avg_quantity
FROM (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
) AS filtered
GROUP BY filtered.order_id;


-- =============================================================
-- Завдання 4. Те ж саме, але через CTE (WITH … AS temp)
-- =============================================================

WITH temp AS (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    temp.order_id,
    AVG(temp.quantity) AS avg_quantity
FROM temp
GROUP BY temp.order_id;


-- =============================================================
-- Завдання 5. Функція ділення двох FLOAT-параметрів
-- =============================================================

DROP FUNCTION IF EXISTS divide_floats;

DELIMITER //
CREATE FUNCTION divide_floats(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF b = 0 THEN
        RETURN NULL;
    END IF;
    RETURN a / b;
END//
DELIMITER ;

-- Застосування функції до order_details.quantity (ділимо на 2.5)
SELECT
    id,
    order_id,
    product_id,
    quantity,
    divide_floats(quantity, 2.5) AS quantity_divided
FROM order_details;
