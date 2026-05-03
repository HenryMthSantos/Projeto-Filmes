# 🎬 Projeto SQL - Análise de Filmes

## 📌 Sobre o Projeto

Este projeto foi desenvolvido com o objetivo de realizar uma análise exploratória de dados utilizando SQL, aplicando consultas para extrair insights relevantes sobre uma base de filmes.

A análise busca identificar padrões relacionados a avaliações, gêneros, anos de lançamento, duração dos filmes e distribuição de categorias.

O projeto demonstra habilidades em manipulação de banco de dados, criação de queries e análise de informações utilizando SQL.

---

## 🚀 Tecnologias Utilizadas

* SQL
* MySQL / SQLite
* GitHub
* Jupyter Notebook (opcional)

---

## 📂 Estrutura do Projeto

```bash
Projeto_Filmes_SQL/
│
├── database/
│   └── sql_codigos_filmes.sql
│
├── README.md
├── requirements.txt
├── .gitignore
└── imagens/
```

---

## 🔎 Etapas da Análise

### 1. Criação e Organização do Banco

* Criação das tabelas
* Inserção de dados
* Organização das colunas
* Definição de tipos de dados

### 2. Consultas SQL Realizadas

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* JOIN
* Funções de agregação
* Subqueries

### 3. Análises Desenvolvidas

* Filmes mais bem avaliados
* Filmes por gênero
* Filmes por ano de lançamento
* Média de avaliações
* Distribuição por categorias
* Filmes com maior duração

---

## 📈 Principais Insights

Durante a análise foi possível:

* Identificar gêneros mais frequentes
* Encontrar filmes com maiores avaliações
* Comparar quantidade de filmes por categoria
* Avaliar distribuição dos dados
* Identificar padrões entre anos de lançamento

---

## 📊 Exemplos de Consultas

```sql
SELECT genero, COUNT(*) AS quantidade_filmes
FROM filmes
GROUP BY genero
ORDER BY quantidade_filmes DESC;
```

```sql
SELECT AVG(nota) AS media_avaliacao
FROM filmes;
```

---

## 📌 Resultados Obtidos

* Identificação dos gêneros mais populares
* Comparação de avaliações entre filmes
* Distribuição da quantidade de filmes por categoria
* Criação de consultas para análise exploratória
* Aplicação prática de SQL para análise de dados

---

## 🎯 Objetivo do Projeto

Este projeto tem como objetivo demonstrar habilidades em:

* Banco de Dados
* SQL
* Análise de Dados
* Criação de Queries
* Extração de Insights
* Organização de Projetos no GitHub

---

## 📷 Possíveis Prints do Projeto

Você pode adicionar imagens na pasta `imagens/` com:

* Resultado das queries
* Estrutura do banco de dados
* Prints das tabelas
* Resultados das análises

---

## ▶️ Como Executar o Projeto

1. Clone este repositório:

```bash
git clone https://github.com/seuusuario/Projeto_Filmes_SQL.git
```

2. Abra o arquivo SQL no MySQL Workbench, SQLite ou outro gerenciador de banco.

3. Execute o script SQL.

4. Rode as consultas para visualizar os resultados.

---

## 📌 Conclusão

Este projeto demonstra a aplicação prática de SQL para exploração e análise de dados.

As consultas permitiram gerar insights relevantes sobre a base de filmes, reforçando habilidades importantes em banco de dados e análise.

O projeto também evidencia organização, documentação e boas práticas para construção de portfólio.

---

## 👨‍💻 Autor

**Henry Matheus Santos**

Projeto desenvolvido para fins de estudo e portfólio.
