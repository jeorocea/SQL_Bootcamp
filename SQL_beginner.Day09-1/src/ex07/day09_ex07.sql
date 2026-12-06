CREATE FUNCTION func_minimum(VARIADIC arr numeric[])
RETURNS numeric AS $$

SELECT min(i) FROM unnest(arr) g(i);
$$ LANGUAGE SQL;
