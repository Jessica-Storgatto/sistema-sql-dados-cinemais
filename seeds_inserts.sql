-- SISTEMA DE GERENCIAMENTO DE LOCADORA CINEMAIS
-- DESENVOLVIDO POR: Jéssica de Albuquerque Storgatto
-- INSTITUIÇÃO: Universidade Cruzeiro do Sul
-- DISCIPLINA: Modelagem de Banco de Dados
-- EXPERIÊNCIA PRÁTICA — ENTREGA 4 (IMPLEMENTAÇÃO E MANIPULAÇÃO DE DADOS)
-- DATA: 27/11/2025

-- NOTA TÉCNICA: CTEs PARA RESOLUÇÃO DINÂMICA DE CHAVES ESTRANGEIRAS
-- EM AMBIENTES REAIS, OS IDs SÃO GERADOS AUTOMATICAMENTE E PODEM VARIAR
-- EVITAMOS VALORES FIXOS (HARDCODING) PARA IDs
-- UTILIZAMOS CTEs (COMMON TABLE EXPRESSIONS) PARA CAPTURAR CHAVES DINAMICAMENTE
-- ATRAVÉS DE JOINS COM IDENTIFICADORES NATURAIS ÚNICOS (TÍTULOS, CPF, ETC.)
-- GARANTE RELACIONAMENTOS CORRETOS INDEPENDENTE DA ORDEM DE INSERÇÃO OU VALORES DE IDs.

-- ** EXECUÇÃO VIA COMMAND PROMPT (CONTÉM META-COMANDOS PSQL) **

-- META-COMANDO PSQL
-- GARANTE A EXIBIÇÃO CORRETA DE CARACTERES ACENTUADOS E ESPECIAIS
-- DEFINE A CODIFICAÇÃO COMO UTF-8.
\encoding UTF8

-- POVOAMENTO: TABELA "categoria"
INSERT INTO categoria (genero) VALUES
('Ação'),
('Comédia'),
('Drama'),
('Ficção Científica'),
('Terror'),
('Romance'),
('Aventura'),
('Documentário');

-- POVOAMENTO: TABELA "filme" (OTIMIZADA; EMPREGO DE CTE)
WITH categoria_lookup AS (
    SELECT genero, id FROM categoria
)
INSERT INTO filme (titulo, ano, duracao, classificacao, id_categoria)
SELECT
    dataset.titulo,
    dataset.ano,
    dataset.duracao,
    dataset.classificacao,
    cat.id
FROM (VALUES
    ('O Protetor', 2014, 132, '16', 'Ação'),
    ('Como Se Fosse a Primeira Vez', 2004, 99, '12', 'Comédia'),
    ('Forrest Gump', 1994, 142, '14', 'Drama'),
    ('Interestelar', 2014, 169, '10', 'Ficção Científica'),
    ('O Iluminado', 1980, 146, '16', 'Terror'),
    ('Diário de uma Paixão', 2004, 123, '12', 'Romance'),
    ('Indiana Jones e os Caçadores da Arca Perdida', 1981, 115, '12', 'Aventura'),
    ('Amy', 2015, 128, '12', 'Documentário')
) AS dataset(titulo, ano, duracao, classificacao, genero_categoria)
JOIN categoria_lookup cat ON cat.genero = dataset.genero_categoria;

-- POVOAMENTO: TABELA "cliente"
INSERT INTO cliente (cpf, nome, email, telefone, endereco) VALUES
('123.456.789-00', 'João Silva', 'joao.silva@email.com', '(11) 99999-1234', 'Rua das Flores, 123 - Centro - São Paulo/SP'),
('234.567.890-11', 'Maria Santos', 'maria.santos@email.com', '(11) 88888-5678', 'Av. Paulista, 456 - Bela Vista - São Paulo/SP'),
('345.678.901-22', 'Pedro Oliveira', 'pedro.oliveira@email.com', '(11) 77777-9012', 'Rua Augusta, 789 - Consolação - São Paulo/SP'),
('456.789.012-33', 'Ana Costa', 'ana.costa@email.com', '(11) 66666-3456', 'Alameda Santos, 321 - Cerqueira César - São Paulo/SP'),
('567.890.123-44', 'Carlos Eduardo Ferreira', 'carlos.ferreira@email.com', '(11) 95555-7890', 'Rua Haddock Lobo, 234 - Cerqueira César - São Paulo/SP'),
('678.901.234-55', 'Juliana Almeida', 'juliana.almeida@email.com', '(11) 94444-1234', 'Alameda Jaú, 567 - Jardim Paulista - São Paulo/SP'),
('789.012.345-66', 'Ricardo Mendes', 'ricardo.mendes@email.com', '(11) 93333-4567', 'Rua Oscar Freire, 890 - Pinheiros - São Paulo/SP'),
('890.123.456-77', 'Fernanda Castro', 'fernanda.castro@email.com', '(11) 92222-6789', 'Av. Brigadeiro Faria Lima, 1234 - Itaim Bibi - São Paulo/SP'),
('901.234.567-88', 'Roberto Nascimento', 'roberto.nascimento@email.com', '(11) 91111-2345', 'Rua Estados Unidos, 456 - Jardim América - São Paulo/SP'),
('012.345.678-99', 'Patrícia Rocha', 'patricia.rocha@email.com', '(11) 90000-5678', 'Alameda Lorena, 789 - Jardins - São Paulo/SP'),
('111.222.333-44', 'Marcos Vinicius Lima', 'marcos.lima@email.com', '(11) 98888-9012', 'Rua Bela Cintra, 321 - Consolação - São Paulo/SP'),
('222.333.444-55', 'Camila Duarte', 'camila.duarte@email.com', '(11) 97777-3456', 'Av. Rebouças, 654 - Pinheiros - São Paulo/SP');

-- POVOAMENTO: TABELA "funcionario"
INSERT INTO funcionario (nome, cargo) VALUES
('Carla Souza', 'Atendente'),
('Fernanda Lima', 'Gerente'),
('Renata Moraes', 'Atendente');

-- POVOAMENTO: TABELA "midia" (OTIMIZADA; EMPREGO DE CTE)
WITH filme_lookup AS (
    SELECT titulo, id FROM filme
)
INSERT INTO midia (tipo, disponibilidade, id_filme)
SELECT
    dataset.tipo,
    dataset.disponibilidade,
    fil.id
FROM (VALUES
    ('DVD', true, 'O Protetor'),
    ('DVD', true, 'O Protetor'),
    ('Blu-Ray', true, 'O Protetor'),
    ('DVD', true, 'Como Se Fosse a Primeira Vez'),
    ('DVD', true, 'Como Se Fosse a Primeira Vez'),
    ('Blu-Ray', true, 'Forrest Gump'),
    ('DVD', true, 'Interestelar'),
    ('Blu-Ray', true, 'Interestelar'),
    ('DVD', true, 'O Iluminado'),
    ('DVD', true, 'Diário de uma Paixão'),
    ('DVD', true, 'Indiana Jones e os Caçadores da Arca Perdida'),
    ('Blu-Ray', true, 'Amy')
) AS dataset(tipo, disponibilidade, titulo_filme)
JOIN filme_lookup fil ON fil.titulo = dataset.titulo_filme;

-- POVOAMENTO: TABELA "locacao" (OTIMIZADA; EMPREGO DE CTE)
WITH cliente_lookup AS (
    SELECT cpf FROM cliente
),
funcionario_lookup AS (
    SELECT nome, id FROM funcionario
),
midia_lookup AS (
    SELECT m.id, m.tipo, f.titulo as titulo_filme
    FROM midia m
    JOIN filme f ON m.id_filme = f.id
    WHERE m.disponibilidade = true
)
INSERT INTO locacao (data_locacao, data_devolucao, valor, cpf_cliente, id_funcionario, id_midia)
SELECT
    dataset.data_locacao,
    dataset.data_devolucao,
    dataset.valor,
    cli.cpf,
    fun.id,
    mid.id
FROM (VALUES
    (DATE '2025-11-20', DATE '2025-11-22', 8.50, '123.456.789-00', 'Carla Souza', 'DVD', 'O Protetor'),
    (DATE '2025-11-21', DATE '2025-11-23', 8.50, '234.567.890-11', 'Fernanda Lima', 'DVD', 'Como Se Fosse a Primeira Vez'),
    (DATE '2025-11-22', DATE '2025-11-24', 10.00, '456.789.012-33', 'Renata Moraes', 'DVD', 'O Iluminado'),
    (DATE '2025-11-23', DATE '2025-11-25', 8.50, '567.890.123-44', 'Carla Souza', 'DVD', 'Forrest Gump'),
    (DATE '2025-11-24', DATE '2025-11-26', 10.00, '678.901.234-55', 'Renata Moraes', 'Blu-Ray', 'Interestelar'),
    (DATE '2025-11-25', DATE '2025-11-27', 8.50, '789.012.345-66', 'Fernanda Lima', 'DVD', 'Diário de uma Paixão'),
    (DATE '2025-11-26', DATE '2025-11-28', 10.00, '890.123.456-77', 'Carla Souza', 'Blu-Ray', 'Amy'),
    (DATE '2025-11-27', DATE '2025-11-29', 8.50, '901.234.567-88', 'Renata Moraes', 'DVD', 'Indiana Jones e os Caçadores da Arca Perdida'),
    (DATE '2025-11-28', DATE '2025-11-30', 10.00, '012.345.678-99', 'Fernanda Lima', 'Blu-Ray', 'Forrest Gump'),
    (DATE '2025-11-29', DATE '2025-12-01', 8.50, '111.222.333-44', 'Carla Souza', 'DVD', 'O Iluminado'),
    (DATE '2025-11-29', DATE '2025-12-02', 10.00, '222.333.444-55', 'Renata Moraes', 'Blu-Ray', 'Amy'),
    (DATE '2025-11-29', DATE '2025-12-03', 8.50, '123.456.789-00', 'Fernanda Lima', 'DVD', 'Diário de uma Paixão'),
    (DATE '2025-11-15', DATE '2025-11-17', 10.00, '345.678.901-22', 'Carla Souza', 'Blu-Ray', 'Interestelar'),
    (DATE '2025-11-18', DATE '2025-11-20', 8.50, '234.567.890-11', 'Fernanda Lima', 'DVD', 'Como Se Fosse a Primeira Vez'),
    (DATE '2025-11-19', DATE '2025-11-21', 10.00, '456.789.012-33', 'Renata Moraes', 'DVD', 'O Iluminado'),
    (DATE '2024-05-15', DATE '2024-05-17', 7.50, '123.456.789-00', 'Carla Souza', 'DVD', 'O Protetor'),
    (DATE '2024-05-15', DATE '2024-05-17', 7.50, '234.567.890-11', 'Carla Souza', 'DVD', 'Como Se Fosse a Primeira Vez'),
    (DATE '2024-06-10', DATE '2024-06-12', 8.00, '345.678.901-22', 'Fernanda Lima', 'Blu-Ray', 'Interestelar'),
    (DATE '2025-10-15', DATE '2025-10-17', 8.50, '456.789.012-33', 'Renata Moraes', 'DVD', 'O Iluminado'),
    (DATE '2024-03-20', DATE '2024-03-22', 9.00, '567.890.123-44', 'Carla Souza', 'DVD', 'Forrest Gump'),
    (DATE '2024-04-10', DATE '2024-04-12', 7.50, '678.901.234-55', 'Fernanda Lima', 'Blu-Ray', 'Amy')
) AS dataset(data_locacao, data_devolucao, valor, cpf_cliente, nome_funcionario, tipo_midia, titulo_filme)
JOIN cliente_lookup cli ON cli.cpf = dataset.cpf_cliente
JOIN funcionario_lookup fun ON fun.nome = dataset.nome_funcionario
JOIN midia_lookup mid ON mid.tipo = dataset.tipo_midia AND mid.titulo_filme = dataset.titulo_filme;

-- ATUALIZA DISPONIBILIDADE DAS MÍDIAS LOCADAS
UPDATE midia 
SET disponibilidade = false 
WHERE id IN (SELECT id_midia FROM locacao);

-- POVOAMENTO: TABELA "multa" (OTIMIZADA; EMPREGO DE CTE)
WITH locacao_lookup AS (
    SELECT l.id, c.cpf, f.titulo, l.data_locacao
    FROM locacao l
    JOIN cliente c ON l.cpf_cliente = c.cpf
    JOIN midia m ON l.id_midia = m.id
    JOIN filme f ON m.id_filme = f.id
)
INSERT INTO multa (valor, id_locacao)
SELECT
    dataset.valor,
    loc.id
FROM (VALUES
    (5.00, '123.456.789-00', 'O Protetor', DATE '2025-11-20'),
    (5.00, '234.567.890-11', 'Como Se Fosse a Primeira Vez', DATE '2025-11-21'),
    (7.50, '456.789.012-33', 'O Iluminado', DATE '2025-11-22'),
    (6.00, '567.890.123-44', 'Forrest Gump', DATE '2025-11-23'),
    (8.00, '678.901.234-55', 'Interestelar', DATE '2025-11-24'),
    (5.50, '789.012.345-66', 'Diário de uma Paixão', DATE '2025-11-25'),
    (10.00, '123.456.789-00', 'O Protetor', DATE '2024-05-15'),
    (8.50, '345.678.901-22', 'Interestelar', DATE '2024-06-10'),
    (9.00, '567.890.123-44', 'Forrest Gump', DATE '2024-03-20'),
    (7.50, '678.901.234-55', 'Amy', DATE '2024-04-10')
) AS dataset(valor, cpf_cliente, titulo_filme, data_locacao)
JOIN locacao_lookup loc ON loc.cpf = dataset.cpf_cliente
                   AND loc.titulo = dataset.titulo_filme
                   AND loc.data_locacao = dataset.data_locacao;