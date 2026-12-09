# ObraCerta — Roadmap

| Item | Definição |
|---|---|
| **Escopo** | Construção do MVP (ver [`visao.md`, seção 7](visao.md#7-escopo-do-mvp)) |
| **Situação** | M1 em andamento |
| **Atualizado em** | 2026-12-09 |

Este documento detalha a fase de **Construção** do [roadmap da visão do produto](visao.md#15-roadmap) em marcos. Cada marco entrega algo verificável e termina com o CI verde. Os marcos não têm datas: a ordem e as dependências entre eles são o que importa.

---

## Princípios de ordenação

- **Fatias verticais:** cada caso de uso atravessa todas as camadas (banco, domínio, aplicação e API) antes do próximo começar, em vez de construir uma camada inteira de cada vez;
- **Risco primeiro:** as regras com mais incerteza e maior impacto, as financeiras, entram no MVP antes de módulos de apoio como planejamento e compras;
- **Aspectos transversais cedo:** tratamento de erros, autenticação e configuração afetam todos os endpoints e entram antes que eles se multipliquem;
- **Entrega cedo:** o primeiro deploy acontece logo depois da autenticação, quando ainda há poucas funcionalidades para depurar;
- **Especificação antes do código:** cada módulo de negócio tem suas regras documentadas em [`regras/`](regras/) antes da implementação.

---

## Visão geral

| Marco | Entrega | Situação |
|---|---|---|
| [M0](#m0--fundação) | Fundação do projeto | Concluído |
| [M1](#m1--obra-persistência) | Obra: persistência | Em andamento |
| [M2](#m2--obra-api) | Obra: API | Planejado |
| [M3](#m3--identidade-e-acesso) | Identidade e acesso | Planejado |
| [M4](#m4--entrega) | Entrega | Planejado |
| [M5](#m5--ciclo-de-vida-da-obra) | Ciclo de vida da obra | Planejado |
| [M6](#m6--orçamento) | Orçamento | Planejado |
| [M7](#m7--despesas) | Despesas | Planejado |
| [M8](#m8--pagamentos) | Pagamentos | Planejado |
| [M9](#m9--resumo-financeiro) | Resumo financeiro | Planejado |
| [M10](#m10--endurecimento) | Endurecimento | Planejado |
| [M11](#m11--validação) | Validação | Planejado |

---

## Marcos

### M0 — Fundação

**Situação:** Concluído

**Objetivo:** ter um projeto que se constrói e se verifica da mesma forma em qualquer máquina.

**Escopo:**

- [x] Visão do produto, escopo do MVP e glossário
- [x] Build reproduzível: Java 25 fixado no `.sdkmanrc`, verificado pelo `maven-enforcer-plugin`, e Maven Wrapper
- [x] Health check com Spring Boot Actuator
- [x] Integração contínua com GitHub Actions
- [x] ADRs 0001 a 0005 e README
- [x] Regras de negócio da gestão de obras ([`regras/gestao-de-obras.md`](regras/gestao-de-obras.md))

**Concluído quando:** `./mvnw verify` passa localmente e no CI a partir de um clone limpo.

### M1 — Obra: persistência

**Situação:** Em andamento

**Objetivo:** persistir obras com as regras da especificação garantidas no domínio e no banco.

**Escopo:**

- [x] Identificador UUID v7 ([ADR 0006](adr/0006-uuid-v7-como-chave-primaria.md))
- [x] PostgreSQL local com Docker Compose, migração Flyway `V1` e testes de integração com Testcontainers
- [ ] Domínio: `Address`, `ConstructionStatus` e `Construction`, com testes unitários
- [ ] Mapeamento JPA, `ConstructionRepository` e testes de integração da persistência

**Concluído quando:** uma obra válida é salva e lida em um PostgreSQL real, e uma obra inválida é recusada pela entidade e pelo banco.

### M2 — Obra: API

**Situação:** Planejado · **Depende de:** M1

**Objetivo:** cadastrar, consultar e listar obras pela API (UC-01 a UC-03).

**Escopo:**

- [ ] Endpoints sob `/api/v1/constructions`, com DTOs de entrada e saída
- [ ] Validação de entrada com Bean Validation
- [ ] Erros padronizados em Problem Details, com tratamento centralizado
- [ ] Listagem paginada
- [ ] Documentação OpenAPI

**Concluído quando:** os critérios de aceite CA-01 a CA-14 estão cobertos por testes automatizados.

### M3 — Identidade e acesso

**Situação:** Planejado · **Depende de:** M2

**Objetivo:** cada obra pertence a um usuário, e só ele a acessa.

**Escopo:**

- [ ] Especificação das regras de identidade
- [ ] Cadastro de usuários e armazenamento seguro de senhas
- [ ] Autenticação com Spring Security
- [ ] Proprietário da obra, incluído por nova migração
- [ ] Obra de outro usuário tratada como inexistente

**Concluído quando:** nenhum endpoint de negócio responde sem autenticação, e testes comprovam que um usuário não acessa obras de outro.

### M4 — Entrega

**Situação:** Planejado · **Depende de:** M3

**Objetivo:** executar a aplicação fora do ambiente de desenvolvimento.

**Escopo:**

- [ ] Imagem Docker da aplicação
- [ ] Configuração por ambiente, com segredos fora do repositório
- [ ] Ambiente de demonstração

**Concluído quando:** o ambiente de demonstração é atualizado a partir do repositório e responde ao health check.

### M5 — Ciclo de vida da obra

**Situação:** Planejado · **Depende de:** M3

**Objetivo:** acompanhar a obra do planejamento à conclusão.

**Escopo:**

- [ ] Especificação dos casos de uso de transição e de alteração, incluindo o adiamento
- [ ] Iniciar, concluir e cancelar obra
- [ ] Alterar dados da obra

**Concluído quando:** as transições inválidas são recusadas e as permitidas são cobertas por testes.

### M6 — Orçamento

**Situação:** Planejado · **Depende de:** M3

**Objetivo:** definir quanto a obra pode custar.

**Escopo:**

- [ ] Conversas com potenciais usuários sobre o controle financeiro atual
- [ ] Especificação das regras financeiras ([`visao.md`, seção 9.2](visao.md#92-financeiro))
- [ ] Representação de valores monetários com `BigDecimal`, escala e arredondamento centralizados
- [ ] Orçamento inicial da obra

**Concluído quando:** o orçamento é registrado e consultado, com as regras monetárias cobertas por testes unitários.

### M7 — Despesas

**Situação:** Planejado · **Depende de:** M6

**Objetivo:** registrar as obrigações financeiras da obra.

**Escopo:**

- [ ] Despesas vinculadas à obra e classificadas por categoria
- [ ] Cancelamento de despesas preservando o histórico

**Concluído quando:** despesas são registradas e canceladas sem apagar ou sobrescrever registros.

### M8 — Pagamentos

**Situação:** Planejado · **Depende de:** M7

**Objetivo:** registrar a quitação das despesas.

**Escopo:**

- [ ] Pagamentos totais e parciais
- [ ] Estornos preservando o histórico
- [ ] Valor pendente por despesa

**Concluído quando:** nenhum pagamento ultrapassa o valor pendente, e estornos geram novos registros.

### M9 — Resumo financeiro

**Situação:** Planejado · **Depende de:** M8

**Objetivo:** responder "quanto já gastamos e quanto ainda temos" com dados confiáveis.

**Escopo:**

- [ ] Valores previsto, comprometido, pago e pendente, e saldo disponível
- [ ] Comparação entre orçamento e valores registrados

**Concluído quando:** o resumo é calculado conforme as definições do glossário, com casos de borda cobertos por testes.

### M10 — Endurecimento

**Situação:** Planejado · **Depende de:** M9

**Objetivo:** preparar o sistema para uso real.

**Escopo:**

- [ ] Controle de concorrência em registros alterados simultaneamente
- [ ] Revisão de consultas e índices
- [ ] Logs estruturados e métricas
- [ ] Auditoria de alterações relevantes, com autor e data
- [ ] Revisão de segurança

**Concluído quando:** os pontos acima estão implementados ou registrados como decisão em ADR.

### M11 — Validação

**Situação:** Planejado · **Depende de:** M10

**Objetivo:** confirmar com usuários reais que o produto resolve o problema.

**Escopo:**

- [ ] Demonstração para potenciais usuários
- [ ] Registro do feedback
- [ ] Revisão do escopo e dos próximos módulos

**Concluído quando:** o feedback está registrado e o próximo ciclo de especificação está definido.

---

## Após o MVP

Os módulos de planejamento e etapas, materiais e compras, documentos e indicadores ([`visao.md`, seção 6](visao.md#6-módulos-do-produto)) serão priorizados com base nos resultados do M11.
