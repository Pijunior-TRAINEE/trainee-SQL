---
titulo: "Conectando Múltiplas Tabelas com Chaves e JOIN"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "40 min"
pre_requisitos: "Módulos 1 e 2 (SELECT, WHERE e GROUP BY)"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "15/12/2026"
---

# Conectando Múltiplas Tabelas com Chaves e JOIN

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Ler e interpretar um **Diagrama Entidade-Relacionamento (DER)**, identificando entidades, atributos, chaves e cardinalidades (`1:N`).
- Identificar chaves primárias (PK) e estrangeiras (FK) que ligam tabelas em um banco relacional.
- Combinar dados de duas ou mais tabelas em uma consulta usando `INNER JOIN`.
- Encontrar registros sem correspondência em outra tabela utilizando `LEFT JOIN` e `IS NULL`.

---

## 1. Mapa do conceito

### O que é

Em bancos relacionais, evitamos repetir dados cadastrais em toda venda: a tabela `vendas` guarda apenas `id_cliente` e `id_produto`, enquanto os nomes ficam nas tabelas `clientes` e `produtos`. Para visualizar como essas tabelas se enxergam antes mesmo de escrever código, usamos um **Diagrama Entidade-Relacionamento (DER)** — o mapa visual do banco — e, no SQL, usamos o comando **`JOIN`** como ponte para cruzar os registros usando esses códigos em comum.

### Como as tabelas se conectam na prática

Imagine o cupom fiscal de uma venda na cafeteria. Para não repetir o nome, o e-mail e a cidade do cliente toda vez que ele compra um café, o banco divide as informações em três tabelas e usa **números de identificação (IDs)** para ligá-las:

**1. Tabela `clientes` (cadastro único):**

| id_cliente (`PK`) | nome | cidade |
| :---: | :--- | :--- |
| **1** | Ana Silva | Belo Horizonte |
| **2** | Bruno Costa | Contagem |

**2. Tabela `produtos` (cardápio único):**

| id_produto (`PK`) | nome | preco |
| :---: | :--- | :---: |
| **10** | Café Expresso | 6.50 |
| **20** | Pão de Queijo | 5.00 |

**3. Tabela `vendas` (registra apenas os códigos):**

| id_venda (`PK`) | id_cliente (`FK`) | id_produto (`FK`) | quantidade | valor_total |
| :---: | :---: | :---: | :---: | :---: |
| 501 | **1** | **10** | 2 | 13.00 |

Olhando para a venda `501`, sabemos que a **Ana Silva** (`id_cliente = 1`) comprou **2 Cafés Expressos** (`id_produto = 10`). O comando `JOIN` serve exatamente para juntar essas três tabelas e montar o relatório legível.

---

### Lendo o Diagrama do Banco (`cafeteria_pi`)

Em projetos reais, você recebe um **Diagrama Entidade-Relacionamento (DER)** mostrando como as tabelas se conectam e quais chaves fazem essa ligação:

```mermaid
flowchart LR
    clientes["clientes<br>(PK: id_cliente)"] ---|"(1, 1)"| realiza{"realiza"}
    realiza ---|"(0, n)"| vendas["vendas<br>(PK: id_venda | FK: id_cliente, id_produto)"]
    produtos["produtos<br>(PK: id_produto)"] ---|"(1, 1)"| compoe{"compõe"}
    compoe ---|"(0, n)"| vendas
```

Como ler esse diagrama passo a passo:

1. **Retângulos são as tabelas e losangos são as ações:**

    * Os retângulos (`clientes`, `produtos`, `vendas`) representam as tabelas do banco.
    * Os losangos (`realiza`, `compõe`) mostram como uma tabela se relaciona com a outra.

2. **Chaves `PK` e `FK` (quem identifica e quem faz a ponte):**

    * **`PK` (*Primary Key* / Chave Primária):** É o código único que identifica cada linha da própria tabela. Por exemplo, na tabela `clientes`, cada pessoa tem um `id_cliente` exclusivo que nunca se repete.
    * **`FK` (*Foreign Key* / Chave Estrangeira):** É uma coluna que guarda a `PK` de **outra tabela** para criar o vínculo entre elas. Na tabela `vendas`, `id_cliente` é uma `FK` porque aponta para quem fez aquela compra.
    * **Regra prática:** Em uma ligação de `(1, 1)` para `(0, n)`, a chave estrangeira (`FK`) sempre fica na tabela do lado `(0, n)` (neste caso, em `vendas`).

3. **Os parênteses `(mínimo, máximo)` mostram a quantidade de ligações:**

    * **`(1, 1)` no lado de `clientes`:** Toda venda registrada pertence a **no mínimo 1 e no máximo 1** cliente (não existe venda sem comprador).
    * **`(0, n)` no lado de `vendas`:** Um cliente cadastrado pode ter **no mínimo 0** vendas (acabou de se cadastrar e ainda não comprou nada) e **no máximo N** (várias) vendas ao longo do tempo.
    * A mesma lógica vale para `produtos`: **1** produto pode aparecer em **0 ou várias (`n`)** vendas.

4. **Como transformar o diagrama em um `JOIN`:**

    Sempre que duas tabelas estiverem ligadas por um losango, você pode juntá-las igualando a `FK` de uma tabela com a `PK` da outra na cláusula `ON`:

    ```sql
    SELECT
        v.id_venda,
        c.nome AS cliente,
        p.nome AS produto,
        v.quantidade,
        v.valor_total
    FROM vendas AS v
    INNER JOIN clientes AS c ON v.id_cliente = c.id_cliente
    INNER JOIN produtos AS p ON v.id_produto = p.id_produto;
    ```

    **Resultado gerado pela consulta:**

    | id_venda | cliente | produto | quantidade | valor_total |
    | :---: | :--- | :--- | :---: | :---: |
    | 501 | Ana Silva | Café Expresso | 2 | 13.00 |

### Por que importa na Pi Júnior

Nos projetos da Pi Júnior, o primeiro contato com um banco legado ou com a documentação de um sistema do cliente costuma ser um diagrama DER. Saber ler esse mapa e traduzir suas ligações para `INNER JOIN` e `LEFT JOIN` evita relatórios incompletos e garante que métricas por cliente ou categoria sejam calculadas corretamente.

### Como se conecta com o resto

- **Vem antes:** Consultas em tabela única (`SELECT`, `WHERE`, `GROUP BY`).
- **Vem depois:** Modelagem e criação de tabelas com chaves (`DER` e `DDL`), carga de dados com Python e views analíticas para visualização.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| DER (Diagrama Entidade-Relacionamento) | Mapa visual que mostra as tabelas, colunas, chaves e ligações de um banco de dados. |
| Cardinalidade (`1:N`) | Regra que indica quantos registros de uma tabela se ligam a outra (ex.: 1 cliente para N vendas). |
| Chave Primária (PK) | Código único que identifica cada linha de uma tabela (ex.: `clientes.id_cliente`). |
| Chave Estrangeira (FK) | Coluna que aponta para a chave primária de outra tabela (ex.: `vendas.id_cliente`). |
| `INNER JOIN` | Traz apenas os registros que têm correspondência nas duas tabelas ao mesmo tempo. |
| `LEFT JOIN` | Mantém todas as linhas da tabela da esquerda, mesmo quando não há par na tabela da direita. |
| `NULL` | Ausência de valor no banco (testado com `IS NULL`, nunca com `= NULL`). |

---

## 2. Mínimo para começar

### O essencial

- **Do diagrama para o `ON`:** Cada linha entre duas tabelas no DER vira uma condição de igualdade no `JOIN` (ex.: `v.id_cliente = c.id_cliente`).
- **Apelidos de tabela:** Escrever `vendas AS v` e `clientes AS c` encurta o código e evita erro quando duas tabelas têm coluna `nome`.
- **`INNER JOIN` vs `LEFT JOIN`:** Use `INNER JOIN` para cruzar registros existentes nos dois lados; use `LEFT JOIN` para não perder registros sem par (ex.: clientes sem compras).

### Preparação do ambiente

No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está rodando (`docker ps`). Caso esteja parado, suba-o na pasta `ambiente/` com:

```bash
cd ambiente
docker compose up -d
```

**Como conferir que deu certo:** no painel da extensão **PostgreSQL** (da Microsoft) no VS Code, expanda `cafeteria_pi → Databases → cafeteria_pi → Schemas → public → Tables → vendas → Constraints` para visualizar as chaves estrangeiras mostradas no diagrama, ou execute direto pelo terminal integrado:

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

- [ ] Consigo ler o diagrama DER da `cafeteria_pi` e explicar com minhas palavras o que o mapa do conceito descreve.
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

    Olhe para o diagrama DER do início do módulo: a tabela `vendas` está no centro ligando `clientes` e `produtos`. Na consulta 1, parta de `vendas` e encadeie dois `INNER JOIN` seguindo essas duas linhas do diagrama.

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