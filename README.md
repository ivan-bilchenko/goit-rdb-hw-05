# goit-rdb-hw-05

Домашнє завдання до Теми 5. Вкладені запити. Повторне використання коду.

## Вміст

- `hw-05.sql` — усі 5 SQL-запитів.
- `p1_*.png` … `p5_*.png` — скриншоти запитів і результатів.

## Пункти

| # | Що робить | Ключове |
|---|-----------|---------|
| 1 | Показує `order_details.*` + `customer_id` з `orders` | subquery у SELECT |
| 2 | Фільтр `order_details` за `orders.shipper_id = 3` | subquery у WHERE |
| 3 | `AVG(quantity)` за `order_id` для рядків з `quantity > 10` | subquery у FROM |
| 4 | Те саме, що п.3, через `WITH temp AS (…)` | CTE |
| 5 | Функція `divide_floats(a FLOAT, b FLOAT) RETURNS FLOAT` + застосування до `quantity` | UDF |

## Порядок виконання

1. `USE hw03;` — база з Теми 3 (Northwind).
2. Запустити запити з `hw-05.sql` по секціях, робити скриншоти:
   - `p1_subquery_select.png`, `p2_subquery_where.png`,
     `p3_subquery_from.png`, `p4_cte.png`,
     `p5_1_function_create.png`, `p5_2_function_apply.png`.
