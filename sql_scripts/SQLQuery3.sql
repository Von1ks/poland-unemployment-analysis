ALTER VIEW v_bezrobocie AS
WITH tabela_stopa AS(
	SELECT 
		CAST(kod AS BIGINT) AS kod, 
		nazwa,
		miesiące,
		wskaźniki,
		CAST(rok AS INT) AS rok,
		CAST(REPLACE(wartosc,',','.') AS FLOAT)/100 AS stopa_bezrobocia 
	FROM t_bezrobocie
	WHERE wskaźniki = 'stopa bezrobocia rejestrowanego'
),
tabela_naplyw AS(
	SELECT
		CAST(kod AS BIGINT) AS kod, 
		nazwa,
		miesiące,
		wskaźniki,
		CAST(rok AS INT) AS rok,
		CAST(REPLACE(wartosc,',','.') AS FLOAT)/100 AS stopa_naplywu
	FROM t_bezrobocie
	WHERE wskaźniki = 'stopa napływu bezrobotnych zarejestrowanych'
)
SELECT
	s.kod,
	s.nazwa,
	s.rok,
	s.stopa_bezrobocia,
	s.miesiące,
	n.stopa_naplywu,
	CONCAT(s.rok, ' ', s.miesiące) AS Data,
	CAST(s.rok AS INT) * 100 + CASE s.miesiące
	WHEN 'styczeń' THEN 1
	WHEN 'luty' THEN 2
	WHEN 'marzec' THEN 3
	WHEN 'kwiecień' THEN 4
	WHEN 'maj' THEN 5
	WHEN 'czerwiec' THEN 6
	WHEN 'lipiec' THEN 7
	WHEN 'sierpień' THEN 8
	WHEN 'wrzesień' THEN 9
	WHEN 'październik' THEN 10
	WHEN 'listopad' THEN 11
	WHEN 'grudzień' THEN 12
	END AS dateno,
	CASE s.miesiące
	WHEN 'styczeń' THEN 1
	WHEN 'luty' THEN 2
	WHEN 'marzec' THEN 3
	WHEN 'kwiecień' THEN 4
	WHEN 'maj' THEN 5
	WHEN 'czerwiec' THEN 6
	WHEN 'lipiec' THEN 7
	WHEN 'sierpień' THEN 8
	WHEN 'wrzesień' THEN 9
	WHEN 'październik' THEN 10
	WHEN 'listopad' THEN 11
	WHEN 'grudzień' THEN 12
	END AS monthno
FROM tabela_naplyw n
JOIN tabela_stopa s
ON s.kod = n.kod
AND s.rok = n.rok
AND s.miesiące = n.miesiące;
