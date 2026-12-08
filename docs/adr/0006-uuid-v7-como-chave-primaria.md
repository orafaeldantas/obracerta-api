# ADR 0006 — Usar UUID v7 como chave primária

- **Status:** Aceita
- **Data:** 2026-12-01

## Contexto

Toda tabela precisa de uma chave primária, e o tipo escolhido afeta todas as tabelas, as chaves estrangeiras e a API.

Os identificadores aparecem nas URLs da API (ex.: `/api/v1/constructions/{id}`). As regras de acesso ([gestão de obras, seção 4](../regras/gestao-de-obras.md#4-acesso)) determinam que uma obra de outro usuário seja tratada como inexistente, sem revelar que ela existe. Identificadores sequenciais permitem enumerar registros e estimar o volume de dados a partir das URLs.

O argumento tradicional contra UUIDs como chave primária é a fragmentação do índice: o UUID v4 é aleatório e distribui as inserções por toda a árvore B. O UUID v7 (RFC 9562) é ordenado pelo tempo, e suas inserções se concentram no fim do índice, como em uma sequência.

## Decisão

- Toda entidade usa uma única chave primária do tipo **UUID v7**, exposta diretamente na API;
- No banco, a coluna é do tipo `UUID`, sem valor padrão;
- O identificador é gerado pela aplicação, pelo Hibernate, ao persistir a entidade (`@UuidGenerator(style = UuidGenerator.Style.VERSION_7)`). A aplicação é a única fonte de identificadores.

## Alternativas consideradas

- **Sequencial (`BIGINT`):** menor (8 bytes, contra 16) e mais legível em logs e consultas, mas expõe o volume de dados e permite enumerar registros pela URL.
- **UUID v4:** impede a enumeração, mas fragmenta o índice da chave primária a cada inserção.
- **Chave dupla** (`BIGINT` interno para chaves estrangeiras e joins, mais um UUID público com `UNIQUE` para a API): reduz o tamanho das chaves estrangeiras nas tabelas filhas, mas mantém dois identificadores e dois índices por tabela, exige traduzir o UUID para o id interno em cada requisição e cria o risco de expor o id interno por descuido. Passa a valer a pena com tabelas na ordem de centenas de milhões de registros e uso intenso de joins, o que não é o caso do ObraCerta.
- **Gerar o UUID no banco** (`DEFAULT uuidv7()`, disponível a partir do PostgreSQL 18): funcionaria para inserções feitas fora da aplicação, mas criaria uma segunda fonte de identificadores.

## Consequências

- Os identificadores não revelam a quantidade de registros nem podem ser adivinhados;
- Cada chave ocupa 16 bytes, o dobro de um `BIGINT`, nas colunas e nos índices. A diferença é desprezível na escala esperada;
- A entidade só recebe o identificador ao ser persistida. Até lá, o identificador é nulo, o que deve ser considerado em `equals` e `hashCode`;
- Inserções feitas diretamente no banco precisam informar o identificador.
