--Таблица transactions содержит id, amount, 
--created_at (формат YYYY-MM-DD). 
--Посчитайте суммарный оборот по каждому дню недели (0=воскресенье, 6=суббота). Выведите day_of_week и total_amount.

SELECT EXTRACT(DOW FROM created_at)::int AS day_of_week, SUM(amount) AS total_amount
FROM transactions
GROUP BY day_of_week
ORDER BY day_of_week;


--Таблицы orders (id, user_id, total, created_at) и 
-- order_items (id, order_id, category, amount). 
-- Найдите категории, где средний чек на заказ превышает 
-- 5000 рублей и было более 3 покупок. Выведите category, avg_order_total, purchase_count
-- Округлите числовые значения до 2 знаков после запятой.

SELECT category, ROUND((AVG(amount))::numeric,2) AS avg_order_total,
COUNT(*) AS purchase_count
FROM order_items 
GROUP BY category
HAVING AVG(amount)>5000
AND COUNT(*) >3;