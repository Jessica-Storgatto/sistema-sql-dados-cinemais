# AUTORIA
Autor(a): Jéssica de Albuquerque Storgatto  
Instituição: Universidade Cruzeiro do Sul  
Disciplina: Modelagem de Banco de Dados  
Atividade: Experiência Prática IV  
Data: 29/11/2025  

# SOBRE O PROJETO (LOCADORA CINEMAIS)
Sistema de banco de dados para gerenciamento de uma locadora de filmes fictícia, desenvolvido como parte da disciplina de Modelagem de Banco de Dados da Universidade Cruzeiro do Sul. O projeto implementa um modelo relacional completo para controle de clientes, filmes, mídias, locações e multas.

# OBJETIVO
Implementar e manipular um banco de dados relacional com operações DML (Data Manipulation Language), incluindo inserções, consultas, atualizações e exclusões de dados, garantindo a integridade referencial e coerência com o modelo lógico.

## Tecnologias Utilizadas
- PostgreSQL 18.0;
- pgModeler 1.2.2 (para modelagem do banco);
- PGAdmin / psql (para execução dos scripts).

## ESTRUTURA
```
sistema-sql-dados-cinemais   
├──   schema_ddl.sql        # Script de criação do banco e tabelas  
├──   seeds_inserts.sql     # Povoamento inicial do banco  
├──   queries_selects.sql   # Consultas e relatórios  
├──   operations_dml.sql    # Comandos de atualização e exclusão  
└── README.md               # Este arquivo  
```  

# FUNCIONALIDADES IMPLEMENTADAS

# TABELAS (INSERTS):
- categoria: Gêneros dos filmes (Ação, Comédia, Drama, etc.);
- filme: Cadastro das obras com informações técnicas;
- midia: Unidades físicas (DVD, Blu-Ray) e disponibilidade;
- cliente: Cadastro de clientes da locadora;
- funcionario: Equipe da locadora;
- locacao: Registros de empréstimos de mídias;
- multa: Controle de multas por atraso na devolução.

# CONSULTAS (SELECT):
1. Filmes Locados no Momento: Mídias atualmente indisponíveis;
2. Top 5 Filmes Mais Populares: Ranking por número de locações;
3. Multas Pendentes: Detalhamento completo de multas em aberto;
4. Clientes Mais Frequentes: Análise de fidelidade e gastos;
5. Filmes Disponíveis por Categoria: Catálogo organizado por gênero.

# ATUALIZAÇÕES (UPDATE):
1. Reajuste de Multas: Acréscimo de 50% para atrasos superiores a 5 dias;
2. Atualização de Disponibilidade: Controle automático do status das mídias;
3. Ajuste de Preços: Atualização de valores para locações de Blu-Ray.

# EXCLUSÕES (DELETES):
1. Limpeza de Locações Antigas: Remoção de registros com mais de 1 ano;
2. Multas Regularizadas: Remoção de débitos quitados antigos (mais de 1 ano);  
3. Mídias com Baixa Demanda: Remoção do catálogo de filmes com baixa demanda.  

## TÉCNICAS AVANÇADAS UTILIZADAS:
- CTEs (Common Table Expressions) para resolver FKs dinamicamente, evitando hardcode de IDs;
- Joins com identificadores naturais (título, CPF, nome) para garantir inserções corretas independente da ordem;
- Controle de integridade: Chaves estrangeiras configuradas com ações de CASCADE, SET NULL e RESTRICT para garantia de consistência nas exclusões e atualizações.

## IMPLEMENTAÇÃO DO SISTEMA:
 
## Pré-requisitos:
- PostgreSQL 18.0 ou superior instalado;
- Credenciais de superusuário (postgres) para execução dos scripts;
- Git para clonagem do repositório.

### 1. Configuração do Ambiente:  
bash  

### 2. Verificar instalação do PostgreSQL:  
psql --version  

### 3. Validar se o diretório PostgreSQL\bin está configurado no PATH:
echo %PATH% | findstr "PostgreSQL"  

### 4. Obtenção do Código Fonte:  
1. bash  
2. git clone <https://github.com/Jessica-Storgatto/sistema-sql-dados-cinemais>  
3. cd locadora-cinemais-sql  

### 5. Validação da Estrutura do Projeto:  
dir /B  

## Sequência de Execução dos Scripts:
### 1. Criação do Esquema do Banco de Dados:  
 psql -U postgres -f schema_ddl.sql

### 2. Carga de Dados Iniciais:  
 psql -U postgres -d locadora_cinemais -f seeds_inserts.sql

### 3. Execução de Consultas - Estado Inicial:  
 psql -U postgres -d locadora_cinemais -f queries_selects.sql

### 4. Aplicação de Operações DML:  
 psql -U postgres -d locadora_cinemais -f operations_dml.sql

### 5. Execução de Consultas - Estado Final:  
psql -U postgres -d locadora_cinemais -f queries_selects.sql  

## Implementação via PGAdmin:
1. Inicialize o PGAdmin e estabeleça conexão com o servidor PostgreSQL;
2. Execute cada script SQL na sequência especificada acima;
3. Analise os resultados retornados por cada conjunto de consultas.