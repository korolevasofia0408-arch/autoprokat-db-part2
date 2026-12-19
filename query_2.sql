SET search_path TO autoprokat, public;

-- 2. Три клиента с наибольшей суммой за завершённые аренды.
-- Сначала округляем срок каждого договора вверх, затем складываем суммы.
SELECT cl.full_name, cl.phone,
       SUM(r.daily_rate * CEIL(EXTRACT(EPOCH FROM
           (r.actual_end_at - r.start_at)) / 86400)) AS total_amount
FROM rental AS r
JOIN client AS cl ON cl.client_id = r.client_id
WHERE r.status = 'closed'
GROUP BY cl.client_id, cl.full_name, cl.phone
ORDER BY total_amount DESC, cl.client_id
LIMIT 3;
