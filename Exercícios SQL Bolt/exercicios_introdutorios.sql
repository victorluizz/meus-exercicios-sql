-- Exercícios 1
-- 1. Encontrando o titulo de cada filme
SELECT title
FROM movies;

-- 2 Encontrando o diretor de cada filme
SELECT director
FROM movies;

-- 3 Encontrando o titulo e diretor de cada filme
SELECT title, director
FROM movies;

-- 4 Encontrando o titulo e ano de cada filme
SELECT title, year
FROM movies;

-- 5 Encontrando todas as informações de cada filme
SELECT *
FROM movies;


-- Exercícios 2
-- 1 Encontrando o filme com o id 6
SELECT title
FROM movies
WHERE id = 6;

-- Encontrando todos os filmes que não foram lançados entre 2000 e 2010
SELECT title
FROM movies
WHERE year NOT BETWEEN 2000 and 2010;

-- Encontra os primeiros 5 filmes da pixar e o ano de lançamento
SELECT title, year
FROM movies
LIMIT 5;

-- Exercício 3
-- 1 Encontrando todos os filmes de Toy Story
SELECT *
FROM movies
WHERE title LIKE "%TOY%";

-- Encontrar todos os filmes dirigidos por John Lasseter
SELECT title
FROM movies
WHERE director = 'John Lasseter';

-- Encontrar todos os filmes e diretores que não foram dirigos por John Lasseter
SELECT title, director
FROM movies
WHERE director != 'John Lasseter';

-- Encontrar todos os filme 'WALL-*'
SELECT title
FROM movies
WHERE title LIKE "WALL-_";

-- Exercício 4
-- Listar todos os diretores dos filmes da Pixar por ordem alfabetica e sem duplicação
SELECT DISTINCT director
FROM movies
ORDER BY director;

-- Listar os últimos 4 filmes da Pixar que foram lançados, ordenado do mais recente para o mais antigo
SELECT title, year
FROM movies
ORDER BY year DESC
LIMIT 4;

-- Listar os cinco primeiros filmes da Pixar classificados em ordem alfabética 
SELECT title FROM movies
ORDER BY title ASC
LIMIT 5;

-- Listar os próximos cinco filmes da Pixar classificados em ordem alfabética 
SELECT title
FROM movies
ORDER BY title
LIMIT 5 OFFSET 5;

-- Exercícios 5
-- Liste todas as cidades canadenses e suas populações
SELECT city, population
FROM north_american_cities
WHERE country = 'Canada';

-- Ordenar todas as cidades dos Estados Unidos por sua latitude de norte a sul
SELECT city
FROM north_american_cities
WHERE country = 'United States'
ORDER BY latitude DESC, longitude ASC;

-- Liste todas as cidades a Oeste de Chicado, ordenadas de oeste a leste
SELECT city
FROM north_american_cities
WHERE longitude < -87.629798
ORDER BY longitude ASC;

-- Liste as duas maiores cidades no Mexico (por população)
SELECT city, population
FROM north_american_cities
WHERE country = 'Mexico'
ORDER BY population DESC
LIMIT 2;

-- Liste a 3ª e 4ª maiores cidades (por população) nos estados unidos e sua população
SELECT city, population
FROM north_american_cities
WHERE country = 'United States'
ORDER BY population DESC
LIMIT 2 OFFSET 2;

-- Exercícios 6
-- Encontre as vendas nacionais e internacionais para cada filme 
SELECT b.international_sales, b.domestic_sales, m.title
FROM movies AS m
INNER JOIN  boxoffice AS b
    ON m.id = b.movie_id;

-- Mostre os números de vendas para cada filme que se saiu melhor internacionalmente do que no mercado interno 
SELECT b.international_sales, m.title, b.domestic_sales
FROM movies AS m
INNER JOIN boxoffice AS b
    ON m.id = b.movie_id
WHERE b.international_sales > b.domestic_sales;

-- Liste todos os filmes por suas classificações em ordem decrescente 
SELECT m.title, b.rating
FROM movies AS m
INNER JOIN boxoffice AS b
    ON m.id = b.movie_id 
ORDER BY b.rating DESC;


-- Exercícios 7
-- Encontre a lista de todos os edifícios que têm funcionários 
SELECT DISTINCT e.building
FROM employees AS e 
LEFT JOIN buildings AS b 
    ON b.building_name = e.building;

-- Encontre a lista de todos os edifícios e sua capacidade
SELECT b.building_name, b.capacity
FROM buildings AS b; 


-- Liste todos os edifícios e os papéis de funcionários distintos em cada edifício (incluindo edifícios vazios) 
SELECT DISTINCT b.building_name, e.role
FROM buildings AS b
LEFT JOIN employees AS e
    ON b.building_name = e.building;

-- Exercícios 8
-- Encontre o nome e o papel de todos os funcionários que não foram designados para um edifício 
SELECT name, role
FROM employees
WHERE building IS NULL;

-- Encontre os nomes dos prédios que não possuem funcionários 
SELECT b.building_name
FROM buildings AS b 
LEFT JOIN employees AS e 
    ON b.building_name = e.building
WHERE e.building IS NULL;

--Exercícios 9
-- Liste todos os filmes e suas vendas combinadas em milhões de dólares 
SELECT m.title, (b.domestic_sales + b.international_sales) / 1000000 as vendas_totais
FROM movies as m
INNER JOIN boxoffice as b
    ON m.id = b.movie_id;

-- Liste todos os filmes e suas classificações em porcentagem
SELECT m.title, (b.rating * 10) as percentual_critica
FROM movies as m
INNER JOIN boxoffice as b 
    ON m.id = b.movie_id;

-- Liste todos os filmes que foram lançados em ano par
SELECT title
FROM movies
WHERE year % 2 = 0;

-- Exercícios 10
-- Encontre o maior tempo que um funcionário esteve no estúdio 
SELECT name, MAX(years_employed) AS tempo_maximo
FROM employees;


-- Para cada função, encontre o número médio de anos empregados pelos funcionários nessa função 
SELECT role, AVG(years_employed) AS tempo_medio
FROM employees
GROUP BY role;

-- Encontre o número total de anos de funcionários trabalhados em cada prédio 
SELECT building, SUM(years_employed) as tempo_trabalhado
FROM employees
GROUP BY building;


-- Exercícios 11
-- Encontre o número de artistas no estúdio (sem uma cláusula HAVING) 
SELECT COUNT(role) AS total_de_artistas
FROM employees
WHERE role == 'Artist';

-- Encontre o número de funcionários de cada função no estúdio 
SELECT role, COUNT(role) as total_funcionarios_por_funcao
FROM employees
GROUP BY role;

-- Encontre o número total de anos empregados por todos os Engenheiros
SELECT role, SUM(years_employed)
FROM employees
GROUP BY role
WHERE role = 'Engineer';

SELECT role, SUM(years_employed)
FROM employees
WHERE role = 'Engineer';

-- Exercícios 12
-- Encontre o número de filmes que cada diretor dirigiu 
SELECT m.director, COUNT(m.director) as total_filmes_dirigidos
FROM movies AS m
GROUP BY m.director;

-- Encontre o total de vendas nacionais e internacionais que podem ser atribuídas a cada diretor
SELECT director, SUM(b.domestic_sales + b.international_sales) AS total_vendas
FROM movies AS m
INNER JOIN boxoffice AS b 
ON m.id = b.movie_id
GROUP BY m.director;