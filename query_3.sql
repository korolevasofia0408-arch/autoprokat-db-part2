SET search_path TO autoprokat, public;

-- 3. Самая частая выдача по каждому филиалу.
-- При равенстве числа выдач первой будет машина с меньшим ID.
WITH ranked AS (
    SELECT pickup_filial_id, car_id, COUNT(*) AS rental_count,
           ROW_NUMBER() OVER (
               PARTITION BY pickup_filial_id
               ORDER BY COUNT(*) DESC, car_id
           ) AS rn
    FROM rental
    WHERE status = 'closed'
    GROUP BY pickup_filial_id, car_id
)
SELECT f.city, f.address, c.brand, c.model, c.plate,
       COALESCE(r.rental_count, 0) AS rental_count
FROM filial AS f
LEFT JOIN ranked AS r ON r.pickup_filial_id = f.filial_id AND r.rn = 1
LEFT JOIN car AS c ON c.car_id = r.car_id
ORDER BY f.city, f.address, f.filial_id;
