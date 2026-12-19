SET search_path TO autoprokat, public;

-- Считаем оплачиваемые сутки по каждой завершённой аренде.
WITH rentals AS (
    SELECT client_id, daily_rate,
           CEIL(EXTRACT(EPOCH FROM (actual_end_at - start_at)) / 86400) AS days
    FROM rental
    WHERE status = 'closed'
)

-- Складываем стоимость аренд по клиентам и выбираем тройку лидеров.
SELECT full_name, phone, SUM(daily_rate * days) AS total_amount
FROM client
JOIN rentals USING (client_id)
GROUP BY client_id, full_name, phone
ORDER BY total_amount DESC, client_id
LIMIT 3;
