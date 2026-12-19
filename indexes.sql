SET search_path TO autoprokat, public;

-- 1. По городу уже можно искать через UNIQUE (city, address) в filial.
-- Для каждого филиала индекс содержит только готовые машины экономкласса.
-- Общая сортировка по нескольким филиалам может остаться.
CREATE INDEX IF NOT EXISTS idx_ready_economy
ON car (filial_id, price_per_day, brand, model, car_id)
WHERE status = 'ready' AND car_class = 'economy';

-- 2. Закрытые договоры сгруппированы в индексе по клиенту.
-- Полей в индексе достаточно для расчёта стоимости аренды.
CREATE INDEX IF NOT EXISTS idx_closed_client
ON rental (client_id) INCLUDE (daily_rate, start_at, actual_end_at)
WHERE status = 'closed';

-- 3. Порядок полей соответствует группировке по филиалу выдачи и машине.
CREATE INDEX IF NOT EXISTS idx_closed_pickup_car
ON rental (pickup_filial_id, car_id)
WHERE status = 'closed';
