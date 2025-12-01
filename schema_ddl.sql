-- ** Database generated with pgModeler (PostgreSQL Database Modeler).
-- ** pgModeler version: 1.2.2
-- ** PostgreSQL version: 18.0
-- ** Project Site: pgmodeler.io
-- ** Model Author: Jéssica de Albuquerque Storgatto

-- ** EXECUÇÃO VIA COMMAND PROMPT (CONTÉM META-COMANDOS PSQL) **

-- META-COMANDO PSQL
-- GARANTE A EXIBIÇÃO CORRETA DE CARACTERES ACENTUADOS E ESPECIAIS
-- DEFINE A CODIFICAÇÃO COMO UTF-8.
\encoding UTF8

-- object: locadora_cinemais | type: DATABASE --
-- DROP DATABASE IF EXISTS locadora_cinemais;
CREATE DATABASE locadora_cinemais;
-- ddl-end --
COMMENT ON DATABASE locadora_cinemais IS E'Sistema de banco de dados para gerenciamento de uma locadora de filmes fictícia, desenvolvido como parte da disciplina de Modelagem de Banco de Dados da Universidade Cruzeiro do Sul. O projeto implementa um modelo relacional completo para controle de clientes, filmes, mídias, locações e multas.';
-- ddl-end --

-- ESTABELECE CONEXÃO COM A NOVA DATABASE locadora_cinemais
-- IMPEDE CRIAÇÃO ACIDENTAL DE TABELAS NA DATABASE PADRÃO postgres
-- HABILITA FLUXO COMPLETO DE CRIAÇÃO VIA SCRIPT ÚNICO
\connect locadora_cinemais

SET search_path TO pg_catalog,public;
-- ddl-end --

-- META-COMANDO PSQL
-- REAPLICA ENCODING UTF8 APÓS CONEXÃO
-- O COMANDO "\connect" PODE RESETAR CONFIGURAÇÕES DE SESSÃO, INCLUINDO ENCODING
-- GARANTE A EXIBIÇÃO CORRETA DE CARACTERES ESPECIAIS
\encoding UTF8

-- object: public.categoria | type: TABLE --
-- DROP TABLE IF EXISTS public.categoria CASCADE;
CREATE TABLE public.categoria (
	id serial NOT NULL,
	genero varchar(100) NOT NULL,
	CONSTRAINT "CATEGORIA_pk" PRIMARY KEY (id)
);
-- ddl-end --
COMMENT ON TABLE public.categoria IS E'Organiza os gêneros dos filmes da locadora (ação, aventura, terror, etc.)';
-- ddl-end --
COMMENT ON COLUMN public.categoria.id IS E'Identificador único automático da categoria de filmes.';
-- ddl-end --
COMMENT ON COLUMN public.categoria.genero IS E'Indica o gênero do filme (ação, comédia, drama, etc.).';
-- ddl-end --
ALTER TABLE public.categoria OWNER TO postgres;
-- ddl-end --

-- object: public.filme | type: TABLE --
-- DROP TABLE IF EXISTS public.filme CASCADE;
CREATE TABLE public.filme (
	id serial NOT NULL,
	titulo varchar(100) NOT NULL,
	ano integer NOT NULL,
	duracao integer NOT NULL,
	classificacao varchar(2) NOT NULL,
	id_categoria integer,
	CONSTRAINT "FILME_pk" PRIMARY KEY (id)
);
-- ddl-end --
COMMENT ON TABLE public.filme IS E'Cadastro dos filmes da locadora.';
-- ddl-end --
COMMENT ON COLUMN public.filme.id IS E'Identificador único automático do filme.';
-- ddl-end --
COMMENT ON COLUMN public.filme.titulo IS E'Nome do filme.';
-- ddl-end --
COMMENT ON COLUMN public.filme.ano IS E'Ano de lançamento do filme.';
-- ddl-end --
COMMENT ON COLUMN public.filme.duracao IS E'Duração do filme (ex.: 1h20min.).';
-- ddl-end --
COMMENT ON COLUMN public.filme.classificacao IS E'Classificação indicativa da idade do público (ex.: L, 10, 12, etc.).';
-- ddl-end --
ALTER TABLE public.filme OWNER TO postgres;
-- ddl-end --

-- object: categoria_fk | type: CONSTRAINT --
-- ALTER TABLE public.filme DROP CONSTRAINT IF EXISTS categoria_fk CASCADE;
ALTER TABLE public.filme ADD CONSTRAINT categoria_fk FOREIGN KEY (id_categoria)
REFERENCES public.categoria (id) MATCH FULL
ON DELETE SET NULL ON UPDATE CASCADE;
-- ddl-end --

-- object: public.midia | type: TABLE --
-- DROP TABLE IF EXISTS public.midia CASCADE;
CREATE TABLE public.midia (
	id serial NOT NULL,
	tipo varchar(10) NOT NULL,
	disponibilidade boolean NOT NULL,
	id_filme integer,
	CONSTRAINT "MIDIA_pk" PRIMARY KEY (id)
);
COMMENT ON TABLE public.midia IS E'Tipos de mídia dos filmes da locadora (Blu-ray, DVD, etc.)';
-- ddl-end --
COMMENT ON COLUMN public.midia.id IS E'Identificador único automático para mídias.';
-- ddl-end --
COMMENT ON COLUMN public.midia.tipo IS E'Tipo de mídia (DVD, Blu-Ray, etc.).';
-- ddl-end --
COMMENT ON COLUMN public.midia.disponibilidade IS E'Disponibilidade da mídia.';
-- ddl-end --
ALTER TABLE public.midia OWNER TO postgres;
-- ddl-end --

-- object: public.locacao | type: TABLE --
-- DROP TABLE IF EXISTS public.locacao CASCADE;
CREATE TABLE public.locacao (
	id serial NOT NULL,
	data_locacao date NOT NULL,
	data_devolucao date NOT NULL,
	valor decimal(10,2) NOT NULL,
	cpf_cliente varchar(20),
	id_funcionario integer,
	id_midia integer,
	CONSTRAINT "LOCACAO_pk" PRIMARY KEY (id)
);
-- ddl-end --
COMMENT ON TABLE public.locacao IS E'Registro das locações dos filmes.';
-- ddl-end --
COMMENT ON COLUMN public.locacao.id IS E'Identificador único automático da locação.';
-- ddl-end --
COMMENT ON COLUMN public.locacao.data_locacao IS E'Data em que a locação foi feita.';
-- ddl-end --
COMMENT ON COLUMN public.locacao.data_devolucao IS E'Data em que a mídia foi devolvida ao estabelecimento CineMais.';
-- ddl-end --
COMMENT ON COLUMN public.locacao.valor IS E'Preço fixo pago pelo cliente referente à locação feita.';
-- ddl-end --
ALTER TABLE public.locacao OWNER TO postgres;
-- ddl-end --

-- object: public.cliente | type: TABLE --
-- DROP TABLE IF EXISTS public.cliente CASCADE;
CREATE TABLE public.cliente (
	cpf varchar(20) NOT NULL,
	nome varchar(100) NOT NULL,
	email varchar(100) NOT NULL,
	telefone varchar(30) NOT NULL,
	endereco varchar(200) NOT NULL,
	CONSTRAINT "CLIENTE_pk" PRIMARY KEY (cpf)
);
-- ddl-end --
COMMENT ON TABLE public.cliente IS E'Registro dos clientes da locadora.';
-- ddl-end --
COMMENT ON COLUMN public.cliente.cpf IS E'Documentação de identificação única do cliente.';
-- ddl-end --
COMMENT ON COLUMN public.cliente.nome IS E'Nome do cliente.';
-- ddl-end --
COMMENT ON COLUMN public.cliente.email IS E'Correio eletrônico do cliente.';
-- ddl-end --
COMMENT ON COLUMN public.cliente.telefone IS E'Número de telefone do cliente para contato.';
-- ddl-end --
COMMENT ON COLUMN public.cliente.endereco IS E'Endereço residencial do cliente.';
-- ddl-end --
ALTER TABLE public.cliente OWNER TO postgres;
-- ddl-end --

-- object: cliente_fk | type: CONSTRAINT --
-- ALTER TABLE public.locacao DROP CONSTRAINT IF EXISTS cliente_fk CASCADE;
ALTER TABLE public.locacao ADD CONSTRAINT cliente_fk FOREIGN KEY (cpf_cliente)
REFERENCES public.cliente (cpf) MATCH FULL
ON DELETE SET NULL ON UPDATE CASCADE;
-- ddl-end --

-- object: public.funcionario | type: TABLE --
-- DROP TABLE IF EXISTS public.funcionario CASCADE;
CREATE TABLE public.funcionario (
	id serial NOT NULL,
	nome varchar(200) NOT NULL,
	cargo varchar(100) NOT NULL,
	CONSTRAINT "FUNCIONARIO_pk" PRIMARY KEY (id)
);
-- ddl-end --
COMMENT ON TABLE public.funcionario IS E'Registro dos funcionários da locadora.';
-- ddl-end --
COMMENT ON COLUMN public.funcionario.id IS E'Identificador único automático do funcionário.';
-- ddl-end --
COMMENT ON COLUMN public.funcionario.nome IS E'Nome completo do funcionário.';
-- ddl-end --
COMMENT ON COLUMN public.funcionario.cargo IS E'Função desempenhada pelo funcionário.';
-- ddl-end --
ALTER TABLE public.funcionario OWNER TO postgres;
-- ddl-end --

-- object: funcionario_fk | type: CONSTRAINT --
-- ALTER TABLE public.locacao DROP CONSTRAINT IF EXISTS funcionario_fk CASCADE;
ALTER TABLE public.locacao ADD CONSTRAINT funcionario_fk FOREIGN KEY (id_funcionario)
REFERENCES public.funcionario (id) MATCH FULL
ON DELETE SET NULL ON UPDATE CASCADE;
-- ddl-end --

-- object: public.multa | type: TABLE --
-- DROP TABLE IF EXISTS public.multa CASCADE;
CREATE TABLE public.multa (
	id serial NOT NULL,
	valor decimal(10,2),
	id_locacao integer NOT NULL,
	CONSTRAINT "MULTA_pk" PRIMARY KEY (id)
);
-- ddl-end --
COMMENT ON TABLE public.multa IS E'Registro das multas geradas por atraso na devolução dos filmes.';
-- ddl-end --
COMMENT ON COLUMN public.multa.id IS E'Identificador único automático referente à multa por atraso na devolução de filme.';
-- ddl-end --
COMMENT ON COLUMN public.multa.valor IS E'Taxa cobrada referente à multa por atraso na devolução de filme.';
-- ddl-end --
ALTER TABLE public.multa OWNER TO postgres;
-- ddl-end --

-- object: locacao_fk | type: CONSTRAINT --
-- ALTER TABLE public.multa DROP CONSTRAINT IF EXISTS locacao_fk CASCADE;
ALTER TABLE public.multa ADD CONSTRAINT locacao_fk FOREIGN KEY (id_locacao)
REFERENCES public.locacao (id) MATCH FULL
ON DELETE RESTRICT ON UPDATE CASCADE;
-- ddl-end --

-- object: multa_uq | type: CONSTRAINT --
-- ALTER TABLE public.multa DROP CONSTRAINT IF EXISTS multa_uq CASCADE;
ALTER TABLE public.multa ADD CONSTRAINT multa_uq UNIQUE (id_locacao);
-- ddl-end --

-- object: filme_fk | type: CONSTRAINT --
-- ALTER TABLE public.midia DROP CONSTRAINT IF EXISTS filme_fk CASCADE;
ALTER TABLE public.midia ADD CONSTRAINT filme_fk FOREIGN KEY (id_filme)
REFERENCES public.filme (id) MATCH FULL
ON DELETE SET NULL ON UPDATE CASCADE;
-- ddl-end --

-- object: midia_fk | type: CONSTRAINT --
-- ALTER TABLE public.locacao DROP CONSTRAINT IF EXISTS midia_fk CASCADE;
ALTER TABLE public.locacao ADD CONSTRAINT midia_fk FOREIGN KEY (id_midia)
REFERENCES public.midia (id) MATCH FULL
ON DELETE SET NULL ON UPDATE CASCADE;
-- ddl-end --