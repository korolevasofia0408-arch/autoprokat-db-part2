SET search_path TO autoprokat, public;

-- 1. Готовые к эксплуатации машины экономкласса в Новосибирске.
SELECT c.brand, c.model, f.address, c.price_per_day
FROM car AS c
JOIN filial AS f ON f.filial_id = c.filial_id
WHERE f.city = 'Новосибирск'
  AND c.car_class = 'economy'
  AND c.status = 'ready'
ORDER BY c.price_per_day, c.brand, c.model, c.car_id;
