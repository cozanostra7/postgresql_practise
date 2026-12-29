--Таблица transactions содержит id, amount, 
--created_at (формат YYYY-MM-DD). 
--Посчитайте суммарный оборот по каждому дню недели (0=воскресенье, 6=суббота). Выведите day_of_week и total_amount.

SELECT EXTRACT(DOW FROM created_at)::int AS day_of_week, SUM(amount) AS total_amount
FROM transactions
GROUP BY day_of_week
ORDER BY day_of_week;