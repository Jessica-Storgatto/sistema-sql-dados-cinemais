-- SISTEMA DE GERENCIAMENTO DE LOCADORA CINEMAIS
-- DESENVOLVIDO POR: Jéssica de Albuquerque Storgatto
-- INSTITUIÇÃO: Universidade Cruzeiro do Sul
-- DISCIPLINA: Modelagem de Banco de Dados
-- EXPERIÊNCIA PRÁTICA — ENTREGA 4 (IMPLEMENTAÇÃO E MANIPULAÇÃO DE DADOS)
-- DATA: 27/11/2025

-- CONSULTA 1: FILMES LOCADOS NO MOMENTO (MÍDIAS INDISPONÍVEIS)
SELECT 
    l.id AS cod_locacao,
    c.nome AS cliente,
    c.cpf,
    f.titulo AS filme,
    m.tipo AS midia,
    l.data_locacao,
    l.data_devolucao AS previsao_devolucao
FROM locacao l
JOIN cliente c ON l.cpf_cliente = c.cpf
JOIN midia m ON l.id_midia = m.id
JOIN filme f ON m.id_filme = f.id
WHERE m.disponibilidade = false
ORDER BY l.data_devolucao ASC;

-- CONSULTA 2: TOP 5 FILMES MAIS POPULARES (COM MAIS LOCAÇÕES)
SELECT 
    f.titulo,
    cat.genero AS categoria,
    COUNT(l.id) AS total_locacoes
FROM filme f
JOIN categoria cat ON f.id_categoria = cat.id
JOIN midia m ON m.id_filme = f.id
JOIN locacao l ON l.id_midia = m.id
GROUP BY f.id, f.titulo, cat.genero
ORDER BY total_locacoes DESC
LIMIT 5;

-- CONSULTA 3: MULTAS PENDENTES COM DETALHES COMPLETOS
SELECT 
    c.nome AS cliente,
    c.cpf,
    f.titulo AS filme,
    m.valor AS multa,
    l.data_devolucao
FROM multa m
JOIN locacao l ON m.id_locacao = l.id
JOIN cliente c ON l.cpf_cliente = c.cpf
JOIN midia mid ON l.id_midia = mid.id
JOIN filme f ON mid.id_filme = f.id
WHERE m.valor > 0
ORDER BY m.valor DESC;

-- CONSULTA 4: CLIENTES MAIS FREQUENTES
SELECT 
    c.nome AS cliente,
    c.cpf,
    COUNT(l.id) AS total_locacoes,
    SUM(l.valor) AS total_gasto
FROM cliente c
LEFT JOIN locacao l ON c.cpf = l.cpf_cliente
GROUP BY c.cpf, c.nome
ORDER BY total_locacoes DESC;

-- CONSULTA 5: FILMES DISPONÍVEIS POR CATEGORIA
SELECT 
    f.titulo,
    cat.genero AS categoria,
    f.ano,
    f.classificacao,
    f.duracao,
    m.tipo AS midia,
    m.id AS cod_midia
FROM filme f
JOIN categoria cat ON f.id_categoria = cat.id
JOIN midia m ON f.id = m.id_filme
WHERE m.disponibilidade = true
ORDER BY cat.genero, f.titulo;