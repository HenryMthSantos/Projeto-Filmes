CREATE DATABASE filmes_relacional;
use filmes_relacional;

CREATE TABLE filmes(
filme_id INT PRIMARY KEY ,
titulo VARCHAR (100),
genero VARCHAR (100),
ano_lancamento INT ,
duracao_min INT , 
classificacao VARCHAR (100),
nota_imdb DECIMAL (3,1));

CREATE TABLE usuarios(
usuario_id INT PRIMARY KEY ,
nome VARCHAR (100),
email VARCHAR (100),
pais VARCHAR (100),
plano VARCHAR (100),
data_cadastro DATE) ;


CREATE TABLE avaliacoes(
avaliacao_id INT PRIMARY KEY ,
usuario_id INT,
filme_id INT ,
nota DECIMAL (2,1),
data_avaliacao DATE,
assistiu_completo VARCHAR (100),
FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id),
FOREIGN KEY (filme_id) REFERENCES filmes(filme_id) ) ;


SET GLOBAL local_infile = 1;

LOAD DATA INFILE "C:/Users/Henry/Downloads/Projeto FIlmes Sql/filmes.csv"
INTO TABLE  filmes
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(filme_id,titulo,genero,ano_lancamento,duracao_min,classificacao,nota_imdb);

LOAD DATA INFILE "C:/Users/Henry/Downloads/Projeto FIlmes Sql/usuarios.csv"
INTO TABLE  usuarios
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(usuario_id,nome,email,pais,plano,data_cadastro);

LOAD DATA INFILE "C:/Users/Henry/Downloads/Projeto FIlmes Sql/avaliacoes.csv"
INTO TABLE  avaliacoes
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(avaliacao_id,usuario_id,filme_id,nota,data_avaliacao,assistiu_completo);

#1-Liste o nome de todos os usuários e os títulos dos filmes que eles avaliaram

SELECT u.nome , f.titulo , a.nota 
FROM avaliacoes a 
INNER JOIN usuarios u ON a.usuario_id =u.usuario_id 
INNER JOIN filmes f ON  a.filme_id = f.filme_id
ORDER BY u.nome;

#2-Mostre o título de cada filme e a nota dada. Exiba também o nome de quem avaliou.

SELECT  f.titulo , u.nome , a.nota 
FROM avaliacoes a 
INNER JOIN usuarios u ON a.usuario_id =u.usuario_id 
INNER JOIN filmes f ON  a.filme_id = f.filme_id
ORDER BY f.titulo;

#3-Quais filmes foram avaliados com nota 5? Mostre o título do filme e o nome do usuário que avaliou.

SELECT f.titulo , u.nome
FROM avaliacoes a
JOIN filmes f ON a.filme_id = f.filme_id
JOIN usuarios u ON a.usuario_id = u.usuario_id
WHERE a.nota =5;

#4-Mostre quantas avaliações cada usuário realizou.

SELECT u.nome , COUNT(*) AS total_avaliacoes
FROM avaliacoes a
JOIN usuarios u ON a.usuario_id = u.usuario_id
GROUP BY u.nome
ORDER BY total_avaliacoes DESC;

#5-Qual a média de notas de cada filme? Mostre o título e a média

SELECT f.titulo ,  ROUND(AVG(a.nota), 2) as media_notas
FROM avaliacoes a
JOIN filmes f ON a.filme_id = f.filme_id 
GROUP BY f.titulo
ORDER BY  media_notas;

#6 Liste TODOS os filmes, mesmo os que ainda não receberam nenhuma avaliação

SELECT f.titulo , f.genero, count(*) as total_avaliacoes
FROM avaliacoes a
LEFT JOIN filmes f ON a.filme_id = f.filme_id 
GROUP BY f.titulo
ORDER BY total_avaliacoes;

#7-Quais filmes NUNCA foram avaliados por nenhum usuário

SELECT f.titulo , f.genero 
FROM filmes f
LEFT JOIN  avaliacoes a ON f.filme_id = a.filme_id
WHERE a.avaliacao_id IS NULL ;


#8 Quais usuários do plano Premium já fizeram alguma avaliação?

SELECT u.nome , u.pais , f.titulo 
FROM usuarios u 
INNER JOIN avaliacoes a ON u.usuario_id = a.usuario_id
INNER JOIN 	filmes f ON a.filme_id = f.filme_id 
WHERE u.plano = "Premium";

#9-Quais filmes foram avaliados por usuários do Brasil?

SELECT f.titulo , f.genero ,COUNT(nota) as avaliacoes_brasil
FROM avaliacoes a
INNER JOIN  filmes f ON a.filme_id = f.filme_id 
INNER JOIN usuarios u ON u.usuario_id = a.usuario_id
WHERE pais ='Brasil'
GROUP BY f.titulo
ORDER BY avaliacoes_brasil DESC; 

#10-Mostre os casos em que o usuário avaliou o filme sem tê-lo assistido por completo.

SELECT u.nome , f.titulo , a.nota 
FROM avaliacoes a
INNER JOIN  filmes f ON a.filme_id = f.filme_id 
INNER JOIN usuarios u ON u.usuario_id = a.usuario_id
WHERE assistiu_completo = 'N';