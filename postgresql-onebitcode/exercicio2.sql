CREATE DATABASE filmes_e_series_tv;

\c filmes_e_series_tv;

-- Criando generos pre definidos
CREATE TYPE generos AS ENUM 
	('Romance', 'Sci-Fi', 'Animação', 
	'Ação', 'Crime', 'Fantasia', 'Drama', 
	'Comédia', 'Drama Histórico', 'Mistério',
	'Aventura', 'Indefinido'
	);

-- Criando 2 situacoes pre definidas do estagio de desenvolvimento da serie
CREATE TYPE situacao_serie AS ENUM ('Em Andamento', 'Finalizada');

-- Criando tabela 'filmes'
CREATE TABLE IF NOT EXISTS filmes (
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	titulo VARCHAR(100) NOT NULL,
	diretor VARCHAR(100) NOT NULL,
	ano SMALLINT NOT NULL CHECK (ano >= 1800 AND ano <= EXTRACT(YEAR FROM CURRENT_DATE)),
	genero generos NOT NULL Default 'Indefinido',
	duracao_minutos SMALLINT NOT NULL CHECK (duracao_minutos > 0),
	avaliacao NUMERIC(3,1) NOT NULL CHECK(avaliacao >= 0 AND avaliacao <= 10),
	bilheteria NUMERIC(13, 2) CHECK (bilheteria >= 0),
	custo NUMERIC(12, 2) CHECK (custo >= 0)
);

-- Criando tabela 'series'
CREATE TABLE IF NOT EXISTS series (
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	titulo VARCHAR(100) NOT NULL,
	criador VARCHAR(100) NOT NULL,
	ano SMALLINT NOT NULL CHECK (ano >= 1800 AND ano <= EXTRACT(YEAR FROM CURRENT_DATE)),
	genero generos NOT NULL DEFAULT 'Indefinido',
	temporadas SMALLINT NOT NULL,
	episodios SMALLINT NOT NULL,
	avaliacao NUMERIC(3,1) NOT NULL CHECK(avaliacao >= 0 AND avaliacao <= 10),
	canal VARCHAR(50) NOT NULL,
	situacao situacao_serie NOT NULL DEFAULT 'Em Andamento'
);

-- Inserindo os Filmes (11 registros)
INSERT INTO filmes (titulo, diretor, ano, genero, duracao_minutos, avaliacao, bilheteria, custo) VALUES
('Mad Max: Fury Road', 'George Miller', 2015, 'Ação', 120, 8.1, 375200000.00, 150000000.00),
('Star Wars', 'George Lucas', 1977, 'Sci-Fi', 121, 8.6, 775398007.00, 11000000.00),
('Super Mario Bros', 'Aaron Horvath, Michael Jelenic', 2023, 'Animação', 92, 7.3, 1300000000.00, 100000000.00),
('Pride and Prejudice', 'Joe Wright', 2005, 'Romance', 129, 7.8, 121147947.00, 28000000.00),
('Back to the Future', 'Robert Zemeckis', 1985, 'Sci-Fi', 116, 8.5, 381109762.00, 19000000.00),
('The Godfather', 'Francis Ford Coppola', 1972, 'Crime', 175, 9.2, 246120974.00, 6000000.00),
('The Lord of the Rings: The Return of the King', 'Peter Jackson', 2003, 'Fantasia', 201, 9.0, 1146030912.00, 94000000.00),
('Treasure Plane', 'Ron Clements, John Musker', 2002, 'Animação', 95, 7.2, 109578115.00, 140000000.00),
('Jurassic Park', 'Steven Spielberg', 1993, 'Aventura', 127, 8.1, 1043580597.00, 63000000.00),
('About Time', 'Richard Curtis', 2013, 'Romance', 123, 7.8, 87100000.00, 12000000.00),
('Transformers', 'Michael Bay', 2007, 'Ação', 144, 7.0, 709709780.00, 150000000.00);

-- Inserindo as Séries de TV (9 registros visíveis na imagem)
INSERT INTO series (titulo, criador, ano, genero, temporadas, episodios, avaliacao, canal, situacao) VALUES
('Breaking Bad', 'Vince Gilligan', 2008, 'Drama', 5, 62, 9.5, 'AMC', 'Finalizada'),
('Game of Thrones', 'David Benioff, D.B. Weiss', 2011, 'Fantasia', 8, 73, 9.3, 'HBO', 'Finalizada'),
('Stranger Things', 'The Duffer Brothers', 2016, 'Sci-Fi', 4, 34, 8.7, 'Netflix', 'Em Andamento'),
('Friends', 'David Crane, Marta Kauffman', 1994, 'Comédia', 10, 236, 8.9, 'NBC', 'Finalizada'),
('The Office', 'Greg Daniels', 2005, 'Comédia', 9, 201, 8.8, 'NBC', 'Finalizada'),
('Vikings', 'Michael Hirst', 2013, 'Drama Histórico', 6, 89, 8.5, 'History Channel', 'Finalizada'),
('Lost', 'J.J. Abrams, Damon Lindelof', 2004, 'Mistério', 6, 121, 8.4, 'ABC', 'Finalizada'),
('Once Upon a Time', 'Edward Kitsis, Adam Horowitz', 2011, 'Fantasia', 7, 155, 7.7, 'ABC', 'Finalizada'),
('The Mentalist', 'Bruno Heller', 2008, 'Crime', 7, 151, 8.1, 'CBS', 'Finalizada');


-- Consultas SQL
SELECT * FROM filmes
ORDER BY titulo ASC;

SELECT * FROM filmes
WHERE bilheteria > 500000000;

SELECT id, titulo, ano, genero, temporadas, episodios, avaliacao, situacao FROM series
ORDER BY ano DESC;

SELECT * FROM series
WHERE situacao = 'Finalizada'
ORDER BY avaliacao DESC;

SELECT * FROM filmes
WHERE ano < 2000;

SELECT titulo, ano, genero, avaliacao FROM filmes
ORDER BY avaliacao DESC;

SELECT 
ROUND(AVG(avaliacao) FILTER (WHERE duracao_minutos <= 120), 2)  AS "Media de avaliacao (filmes de ate 2 horas)", 
ROUND(AVG(avaliacao) FILTER (WHERE duracao_minutos > 120), 2)  AS "Media de avaliacao (filmes com mais de 2 horas)" 
FROM filmes;

SELECT titulo, ano, avaliacao, (bilheteria - custo) AS lucro FROM filmes
ORDER BY lucro DESC;