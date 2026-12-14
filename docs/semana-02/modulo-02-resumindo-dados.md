---
titulo: "Resumindo Dados para Análise com Agregações e GROUP BY"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "40 min"
pre_requisitos: "Módulo 1 (SELECT, WHERE e ORDER BY)"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "13/12/2026"
---

# Resumindo Dados para Análise com Agregações e GROUP BY

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Calcular totais, médias e contagens no banco usando `SUM`, `AVG` e `COUNT`.
- Agrupar registros por categoria ou data com `GROUP BY` para gerar indicadores gerenciais.
- Filtrar grupos resumidos usando `HAVING` e nomear colunas calculadas com `AS`.

---

## 1. Mapa do conceito

### O que é

Funções de agregação e `GROUP BY` funcionam como uma **Tabela Dinâmica do Excel** dentro do SQL: em vez de listar centenas de vendas linha a linha, o banco junta todas as linhas de um mesmo grupo (por exemplo, cada categoria de produto) e devolve apenas o resumo consolidado, como a soma ou a média daquele grupo.

### Por que importa na Pi Júnior

Nos projetos da trilha de **dashboards**, clientes querem enxergar indicadores resumidos (faturamento por mês, pedidos por cidade, ticket médio). Calcular esses resumos direto no SQL deixa o Power BI muito mais rápido e evita erros de cálculo na etapa visual.

### Como se conecta com o resto

- **Vem antes:** Consultas simples, filtros por linha (`WHERE`) e ordenação (`ORDER BY`).
- **Vem depois:** Cruzamento entre tabelas (`JOIN`), criação de tabelas e construção de views analíticas.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
|-------|--------------------------------|
| Função de Agregação | Comando que resume várias linhas em um único valor (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`). |
| `GROUP BY` | Cláusula que divide os registros em grupos antes de aplicar uma soma ou contagem. |
| `HAVING` | Filtro aplicado depois que os grupos já foram calculados. |
| Alias (`AS`) | Apelido dado a uma coluna calculada para deixar o resultado legível. |

---

## 2. Mínimo para começar

### O essencial

- **Contar e somar (`COUNT` e `SUM`):** `COUNT(*)` conta linhas; `SUM(coluna)` soma valores numéricos.
- **Médias e extremos (`AVG`, `MIN`, `MAX`):** Calculam média, menor valor e maior valor de um grupo.
- **Regra do `GROUP BY`:** Toda coluna no `SELECT` que não estiver dentro de uma agregação precisa aparecer no `GROUP BY`.
- **Filtrar grupos (`HAVING`):** Filtra resultados já agrupados (ex.: `HAVING COUNT(*) >= 3`).

### Preparação do ambiente

No terminal integrado do **VS Code** (`Ctrl + '`), entre na pasta `ambiente/` e garanta que o container `pi_junior_sql` está ativo:

```bash
cd ambiente
docker compose up -d
```

**Como conferir que deu certo:** conecte-se ao banco `cafeteria_pi` pelo painel da extensão **PostgreSQL** (da Microsoft) no VS Code e execute `SELECT COUNT(*) FROM vendas;` (pressionando `Ctrl + Shift + E` ou clicando no botão **Play**), ou rode direto pelo terminal integrado:

```bash
docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi -c "SELECT COUNT(*) FROM vendas;"
```

O resultado exibido deve ser `14`.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [SQLBolt — Lesson 10: Queries with aggregates (Pt. 1)](https://sqlbolt.com/lesson/select_queries_with_aggregates) | tutorial | en | 8 min | **Essencial:** praticar `COUNT`, `AVG`, `SUM` e `GROUP BY` nos exercícios interativos. |
| [SQLBolt — Lesson 11: Queries with aggregates (Pt. 2)](https://sqlbolt.com/lesson/select_queries_with_aggregates_pt_2) | tutorial | en | 8 min | **Essencial:** praticar o filtro de grupos com `HAVING`. |
| [W3Schools — SQL GROUP BY](https://www.w3schools.com/sql/sql_groupby.asp) | tutorial | en | 10 min | **Aprofundamento opcional:** testar exemplos adicionais de agrupamento no navegador. |
| [Documentação PostgreSQL — Aggregate Functions](https://www.postgresql.org/docs/current/tutorial-agg.html) | documentação oficial | en | 15 min | **Aprofundamento opcional:** ler a seção *2.7. Aggregate Functions* para ver a sintaxe completa. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está ativo e conectado no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

A diretoria da cafeteria quer entender a composição do cardápio e o faturamento diário para planejar promoções.

### Enunciado

Conectado ao banco `cafeteria_pi` pelo VS Code, escreva e salve em um arquivo `.sql` as consultas que respondem às seguintes perguntas:

1. Quantos produtos existem em cada categoria e qual é o preço médio de cada categoria?
2. Qual foi o faturamento total (`SUM(valor_total)`) por dia (`data_venda`), ordenado do maior para o menor faturamento?
3. Quais categorias possuem 3 ou mais produtos cadastrados?

### Requisitos e restrições

- Salve as 3 consultas comentadas no arquivo `entregas/<seu-nome>/modulo-02/src/resumo_cafeteria.sql`.
- Use apelidos (`AS`) claros em português para todas as colunas calculadas (ex.: `AS total_produtos`).
- Tempo sugerido: 30 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Expanda as tabelas no painel lateral do PostgreSQL no VS Code para conferir os nomes exatos das colunas, depois identifique em cada pergunta qual coluna define o grupo (`GROUP BY`) e qual cálculo resume os valores (`COUNT`, `AVG` ou `SUM`).

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Para arredondar médias decimais, pesquise a função `ROUND(AVG(preco), 2)` no PostgreSQL.

??? tip "Pista 3: um ponto de atenção"

    Usar `WHERE COUNT(*) >= 3` gera erro porque o `WHERE` roda antes do agrupamento; use a cláusula própria para filtrar grupos.

### Critérios de pronto

O desafio está concluído quando:

- [ ] O arquivo `entregas/<seu-nome>/modulo-02/src/resumo_cafeteria.sql` contém as 3 consultas funcionais, comentadas e com apelidos (`AS`).
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-02/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Crie uma 4ª consulta exibindo o maior (`MAX`) e o menor (`MIN`) preço de cada categoria.

---

## 4. Pergunta de pesquisa

### A pergunta

Qual é a diferença entre `WHERE` e `HAVING` em SQL, e em que ordem lógica o banco executa essas duas cláusulas?

### Por que essa pergunta

Saber o momento em que o banco filtra linhas individuais versus grupos evita erros de sintaxe e melhora a velocidade de consultas analíticas na Pi Júnior.

### Por onde começar (opcional)

- Palavras-chave para buscar: `where vs having sql`, `sql order of execution`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. O arquivo `src/resumo_cafeteria.sql`, conforme os critérios de pronto.
2. Uma nota em Markdown com o modelo abaixo.

- **Onde entregar:** no seu fork, dentro da pasta `entregas/<seu-nome>/modulo-02/`, abrindo um Pull Request para o repositório original com título `docs(modulo-02): entrega <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-02/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-02/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   └── resumo_cafeteria.sql
├── entregaveis/
│   └── .gitkeep
└── README.md
```

### Modelo da nota

```markdown
# Resumindo Dados para Análise com Agregações e GROUP BY: nota de [Seu Nome]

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