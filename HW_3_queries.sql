-- вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products
SELECT *
FROM public.products;

-- вибрати тільки стовпчики name, phone з таблиці shippers
SELECT
	name,
	phone
FROM public.shippers;

--  Напишіть SQL команду, за допомогою якої можна знайти середнє, 
-- максимальне та мінімальне значення стовпчика price таблички products
SELECT
	ROUND(AVG(price), 2) AS average_price,
	MAX(price) AS max_price,
	MIN(price) AS min_price
FROM public.products;

-- Напишіть SQL команду, за допомогою якої можна обрати унікальні значення колонок category_id та price таблиці products.
-- Оберіть порядок виведення на екран за спаданням значення price та виберіть тільки 10 рядків.

SELECT DISTINCT 
	category_id,
	price
FROM public.products
ORDER BY price DESC
LIMIT 10;

-- Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків), 
-- які знаходиться в цінових межах від 20 до 100

SELECT COUNT(*) AS products_count
FROM public.products
 -- в задачі не зрозуміло межі включаємо чи ні
 -- 1) враховує межі
WHERE price BETWEEN 20 AND 100;
-- 2) не враховує межі
-- WHERE price > 20 AND price < 100;

--  Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків) та середню ціну (price) 
-- у кожного постачальника (supplier_id)
SELECT
	supplier_id,
	COUNT(*) AS products_count,
	ROUND(AVG(price), 2) AS average_price
FROM public.products
GROUP BY supplier_id 
ORDER BY products_count DESC;