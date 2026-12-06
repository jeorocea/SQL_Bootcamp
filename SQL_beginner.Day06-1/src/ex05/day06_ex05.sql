COMMENT ON TABLE person_discounts IS 'Программа лояльности для возвращения трафика';

COMMENT ON COLUMN person_discounts.id IS 'Уникальный индификатор для записей';
COMMENT ON COLUMN person_discounts.person_id IS 'Индификатор человека';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Индификатор пиццерии';
COMMENT ON COLUMN person_discounts.discount IS 'Персональная скидка на пиццу для совершивших заказ';

--SELECT obj_description(oid) AS table_comment
--FROM pg_class
--WHERE relname = 'person_discounts';

--SELECT col_description('person_discounts'::regclass, ordinal_position) AS column_comment
--FROM information_schema.columns
--WHERE table_name = 'person_discounts';