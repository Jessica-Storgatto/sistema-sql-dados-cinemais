-- SISTEMA DE GERENCIAMENTO DE LOCADORA CINEMAIS
-- DESENVOLVIDO POR: Jéssica de Albuquerque Storgatto
-- INSTITUIÇÃO: Universidade Cruzeiro do Sul
-- DISCIPLINA: Modelagem de Banco de Dados
-- EXPERIÊNCIA PRÁTICA — ENTREGA 4 (IMPLEMENTAÇÃO E MANIPULAÇÃO DE DADOS)
-- DATA: 29/11/2025

-- =============================================
-- COMANDOS UPDATE
-- =============================================

-- UPDATE 1: ATUALIZA VALOR DE MULTA COM ACRÉSCIMO DE 50% PARA ATRASOS SUPERIORES A 5 DIAS
UPDATE multa
SET valor = valor * 1.50
WHERE valor > 0
AND id IN (
    SELECT m.id
    FROM multa m
    JOIN locacao l ON m.id_locacao = l.id
    WHERE l.data_devolucao < CURRENT_DATE - INTERVAL '5 days'
);

-- UPDATE 2: ATUALIZA DISPONIBILIDADE DAS MÍDIAS COM BASE NAS LOCAÇÕES ATIVAS
UPDATE midia m
SET disponibilidade = false
WHERE EXISTS (
    SELECT 1
    FROM locacao l
    WHERE l.id_midia = m.id
    AND l.data_devolucao > CURRENT_DATE
);

-- UPDATE 3: ATUALIZA PREÇO DAS LOCAÇÕES PARA BLU-RAY
UPDATE locacao l
SET valor = 12.00
FROM midia m
WHERE l.id_midia = m.id
AND m.tipo = 'Blu-Ray'
AND l.data_locacao >= CURRENT_DATE - INTERVAL '30 days';

-- =============================================
-- COMANDOS DELETE
-- =============================================

-- DELETE 1: REMOVER LOCAÇÕES ANTIGAS (MAIS DE 1 ANO)
DELETE FROM locacao
WHERE data_locacao < CURRENT_DATE - INTERVAL '1 years'
AND id NOT IN (
    SELECT id_locacao FROM multa WHERE valor > 0
);

-- DELETE 2: REMOVER MULTAS REGULARIZADAS ANTIGAS (MAIS DE 1 ANO)
DELETE FROM multa
WHERE id_locacao IN (
    SELECT id FROM locacao 
    WHERE data_devolucao < CURRENT_DATE - INTERVAL '1 year'
);

-- DELETE 3: REMOVER MÍDIAS DE FILMES COM BAIXA DEMANDA
DELETE FROM midia
WHERE id_filme IN (
    SELECT f.id
    FROM filme f
    LEFT JOIN midia m ON f.id = m.id_filme
    LEFT JOIN locacao l ON m.id = l.id_midia
    GROUP BY f.id
    HAVING COUNT(l.id) < 5
)
AND disponibilidade = true
AND id NOT IN (
    SELECT id_midia FROM locacao 
    WHERE data_locacao > CURRENT_DATE - INTERVAL '6 months'
);