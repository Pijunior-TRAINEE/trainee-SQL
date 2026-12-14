s---
titulo: "Conectando Múltiplas Tabelas com Chaves e JOIN"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "40 min"
pre_requisitos: "Módulos 1 e 2 (SELECT, WHERE e GROUP BY)"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "13/12/2026"
---

# Conectando Múltiplas Tabelas com Chaves e JOIN

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Identificar chaves primárias (PK) e estrangeiras (FK) que ligam tabelas em um banco relacional.
- Combinar dados de duas ou mais tabelas em uma consulta usando `INNER JOIN`.
- Encontrar registros sem correspondência em outra tabela utilizando `LEFT JOIN` e `IS NULL`.

---

## 1. Mapa do conceito

### O que é

Em bancos relacionais, evitamos repetir dados cadastrais em toda venda: a tabela `vendas` guarda apenas `id_cliente` e `id_produto`, enquanto os nomes ficam nas tabelas `clientes` e `produtos`. O comando **`JOIN`** funciona como uma ponte que cruza essas tabelas usando esses códigos em comum para exibir todas as informações juntas.

### Por que importa na Pi Júnior

Nos projetos da Pi Júnior, dados de pedidos, clientes, produtos e regiões quase sempre ficam em tabelas separadas. Dominar `INNER JOIN` e `LEFT JOIN` evita relatórios incompletos e garante que métricas por cliente ou categoria sejam calculadas corretamente.

### Como se conecta com o resto

- **Vem antes:** Consultas em tabela única (`SELECT`, `WHERE`, `GROUP BY`).
- **Vem depois:** Criação de tabelas com chaves (`DDL`), carga de dados com Python e views para Power BI.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| Chave Primária (PK) | Código único que identifica cada linha de uma tabela (ex.: `clientes.id_cliente`). |
| Chave Estrangeira (FK) | Coluna que aponta para a chave primária de outra tabela (ex.: `vendas.id_cliente`). |
| `INNER JOIN` | Traz apenas os registros que têm correspondência nas duas tabelas ao mesmo tempo. |
| `LEFT JOIN` | Mantém todas as linhas da tabela da esquerda, mesmo quando não há par na tabela da direita. |
| `NULL` | Ausência de valor no banco (testado com `IS NULL`, nunca com `= NULL`). |

---

## 2. Mínimo para começar

### O essencial

- **Condição de ligação (`ON`):** Todo `JOIN` exige dizer quais colunas se equivalem (ex.: `v.id_cliente = c.id_cliente`).
- **Apelidos de tabela:** Escrever `vendas AS v` e `clientes AS c` encurta o código e evita erro quando duas tabelas têm coluna `nome`.
- **`INNER JOIN` vs `LEFT JOIN`:** Use `INNER JOIN` para cruzar registros existentes nos dois lados; use `LEFT JOIN` para não perder registros sem par (ex.: clientes sem compras).

### Preparação do ambiente

No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está rodando (`docker ps`). Caso esteja parado, suba-o na pasta `ambiente/` com:

```bash
cd ambiente
docker compose up -d
```

**Como conferir que deu certo:** no painel da extensão **PostgreSQL** (da Microsoft) no VS Code, expanda `cafeteria_pi → Databases → cafeteria_pi → Schemas → public → Tables → vendas → Constraints` para visualizar as chaves estrangeiras, ou execute direto pelo terminal integrado:

```bash
docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi -c "\d vendas"
```

Você verá `id_cliente` e `id_produto` apontando como *Foreign-key constraints* para `clientes` e `produtos`.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [SQLBolt — Lesson 6: Multi-table queries with JOINs](https://sqlbolt.com/lesson/select_queries_with_joins) | tutorial | en | 8 min | **Essencial:** praticar `INNER JOIN` ligando duas tabelas por ID. |
| [SQLBolt — Lesson 7: OUTER JOIN](https://sqlbolt.com/lesson/select_queries_with_outer_joins) | tutorial | en | 8 min | **Essencial:** ver como o `LEFT JOIN` preserva registros sem correspondência. |
| [W3Schools — SQL Joins](https://www.w3schools.com/sql/sql_join.asp) | tutorial | en | 10 min | **Aprofundamento opcional:** consultar os diagramas visuais comparando tipos de JOIN. |
| [Documentação PostgreSQL — Joins Between Tables](https://www.postgresql.org/docs/current/tutorial-join.html) | documentação oficial | en | 15 min | **Aprofundamento opcional:** ler a seção *2.6. Joins Between Tables* na documentação oficial. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está ativo e conectado no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

O marketing da cafeteria precisa cruzar as vendas com os cadastros de clientes e produtos para saber o desempenho por cidade e identificar clientes que ainda não fizeram nenhuma compra.

### Enunciado

Conectado ao banco `cafeteria_pi` pelo VS Code, escreva e salve em um arquivo `.sql` as consultas para responder:

1. Liste todas as vendas exibindo: nome do cliente, nome do produto, quantidade e `valor_total`.
2. Qual é o faturamento total (`SUM(valor_total)`) por cidade dos clientes?
3. Quais clientes cadastrados nunca realizaram nenhuma compra na cafeteria (mostrando nome e e-mail)?

### Requisitos e restrições

- Salve as 3 consultas comentadas no arquivo `entregas/<seu-nome>/modulo-03/src/analise_cruzada.sql`.
- Use apelidos curtos para as tabelas (`v`, `c`, `p`) e apelidos claros (`AS`) para colunas agregadas.
- Tempo sugerido: 30 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Na consulta 1, parta de `vendas` e encadeie dois `INNER JOIN`: um com `clientes` e outro com `produtos`.

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Na consulta 3, comece pela tabela `clientes` e faça um `LEFT JOIN` com `vendas` para manter inclusive quem não comprou.

??? tip "Pista 3: um ponto de atenção"

    Para filtrar quem não tem venda na consulta 3, verifique se `v.id_venda IS NULL`.

### Critérios de pronto

O desafio está concluído quando:

- [ ] O arquivo `entregas/<seu-nome>/modulo-03/src/analise_cruzada.sql` contém as 3 consultas funcionais e comentadas.
- [ ] A consulta 3 retorna apenas os clientes sem compras registradas.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-03/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Liste todos os produtos e a quantidade total vendida de cada um, exibindo `0` para produtos nunca vendidos (pesquise `COALESCE`).

---

## 4. Pergunta de pesquisa

### A pergunta

Qual é a diferença prática entre `INNER JOIN` e `LEFT JOIN`, e quando usar `INNER JOIN` por engano pode esconder informações importantes em um relatório?

### Por que essa pergunta

Nos projetos da Pi Júnior, escolher o tipo errado de junção pode ocultar clientes inativos ou produtos sem giro, distorcendo decisões do cliente.

### Por onde começar (opcional)

- Palavras-chave para buscar: `inner join vs left join sql`, `when to use left join data analysis`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. O arquivo `src/analise_cruzada.sql`, conforme os critérios de pronto.
2. Uma nota em Markdown com o modelo abaixo.

- **Onde entregar:** no seu fork, dentro da pasta `entregas/<seu-nome>/modulo-03/`, abrindo um Pull Request para o repositório original com título `docs(modulo-03): entrega <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-03/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-03/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   └── analise_cruzada.sql
├── entregaveis/
│   └── .gitkeep
└── README.md
```

### Modelo da nota

```markdown
# Conectando Múltiplas Tabelas com Chaves e JOIN: nota de [Seu Nome]

## Contexto

O que eu precisava resolver, em 2 ou 3 frases.

## O que eu fiz

As decisões principais, na ordem em que aconteceram.
Inclua trechos de código ou comandos importantes em blocos com a linguagem indicada.

## O que deu errado e como resolvi

Pelo menos um erro, dúvida ou beco sem saída que encontrei, e como saí dele.

## Resposta à pergunta de pesquisa

Minha resposta, com minhas palavras.

**Fontes:**

- [Título da fonte](link)

## Como reproduzir

Passos para outra pessoa conseguir repetir meu resultado.

## Dúvidas que ficaram

O que ainda não está claro para mim.
```