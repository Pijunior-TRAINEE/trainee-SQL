---
titulo: "Desafio Final: Pipeline Completo Python -> SQL -> Power BI"
trilha: ""
nivel: "iniciante"
tempo_estimado: "1h"
pre_requisitos: "Módulos 1 a 5 concluídos"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "12/12/2026"
---

# Desafio Final: Pipeline Completo Python -> SQL -> Power BI

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Integrar de ponta a ponta o fluxo `Python -> PostgreSQL -> Power BI` no ambiente Docker da Pi Júnior.
- Criar uma `VIEW` em SQL para entregar os dados já cruzados e prontos para visualização.
- Conectar o Power BI Desktop (ou ferramenta visual equivalente) ao banco e construir indicadores claros em uma página.

---

## 1. Mapa do conceito

### O que é

Um pipeline completo liga três etapas: o **Python** trata e carrega os dados brutos, o **PostgreSQL** armazena e cruza as tabelas com segurança (usando uma `VIEW` como tabela virtual pronta), e o **Power BI** lê essa visão para exibir gráficos atualizados aos gestores.

### Por que importa na Pi Júnior

Este fluxo é o padrão dos projetos da trilha de **dashboards**, eliminando planilhas manuais e garantindo que os painéis entregues aos clientes sejam confiáveis e fáceis de manter.

### Como se conecta com o resto

- **Vem antes:** Consultas (`SELECT`, `GROUP BY`, `JOIN`), modelagem (`DDL`/`DML`), Docker CLI e ingestão com Python.
- **Vem depois:** Projetos reais de consultoria na Pi Júnior.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
|-------|--------------------------------|
| Pipeline de Dados | Sequência automatizada por onde o dado passa da coleta até o painel visual. |
| SQL `VIEW` | Consulta salva no banco que funciona como uma tabela virtual pronta para o BI. |
| Conector PostgreSQL | Recurso do Power BI que lê tabelas e views diretamente do banco via `localhost:5432`. |

---

## 2. Mínimo para começar

### O essencial

- **Camada Analítica (`CREATE VIEW`):** Salva um `JOIN` entre `vendas`, `clientes` e `produtos` no banco.
- **Camada Visual (Power BI Desktop):** Conecta em `localhost:5432` (banco `cafeteria_pi`) e carrega a `VIEW`.
- **Alternativa Linux/macOS:** Caso não utilize Windows/Power BI Desktop, gere o painel visual em PNG/PDF usando Python (`matplotlib` ou `plotly`) lendo diretamente da `VIEW` do PostgreSQL.

### Preparação do ambiente

1. Confirme pelo terminal que o container `pi_junior_sql` está ativo (`docker ps` ou `docker compose up -d` na pasta `ambiente/`).
2. No Windows, tenha o **Power BI Desktop** instalado ([powerbi.microsoft.com/pt-br/downloads](https://www.microsoft.com/pt-br/power-platform/products/power-bi/downloads)).

**Como conferir que deu certo:** no Power BI Desktop, acesse *Obter dados -> Banco de dados PostgreSQL* e confirme a janela pedindo servidor e banco de dados.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
|---------|------|--------|-------|------------------|
| [Documentação PostgreSQL — `CREATE VIEW`](https://www.postgresql.org/docs/current/sql-createview.html) | documentação oficial | en | 7 min | **Essencial:** conferir a sintaxe `CREATE OR REPLACE VIEW nome AS SELECT ...`. |
| [Microsoft Learn — Conectar ao PostgreSQL no Power BI](https://learn.microsoft.com/pt-br/power-query/connectors/postgresql) | documentação oficial | pt | 8 min | **Essencial:** seguir os passos de conexão com servidor `localhost:5432` e banco `cafeteria_pi`. |
| [Microsoft Learn — Criar seu primeiro relatório no Power BI](https://learn.microsoft.com/pt-br/power-bi/fundamentals/desktop-getting-started) | tutorial | pt | 15 min | *Aprofundamento opcional:* revisar criação de cartões de KPI e gráficos básicos. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu ambiente está funcionando (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

Chegou a hora de entregar a visão executiva da cafeteria unindo tudo o que você construiu nos módulos anteriores.

### Enunciado

Monte o fluxo completo `Python -> SQL -> Power BI` no banco `cafeteria_pi`:

1. Garanta que os dados novos do Módulo 5 estejam carregados na tabela `vendas` pelo seu script Python.
2. Crie no banco uma `VIEW` chamada `vw_vendas_consolidadas` cruzando `vendas`, `clientes` e `produtos` (com nome do cliente, cidade, produto, categoria, quantidade, valor total e data).
3. Conecte o Power BI Desktop (ou script visual equivalente no Linux/macOS) à `vw_vendas_consolidadas` e monte um painel de 1 página contendo **1 cartão de faturamento total** e **2 gráficos** (ex.: faturamento por categoria e por cidade).

### Requisitos e restrições

- Entregue o script SQL da view (`src/criar_view.sql`), o script Python (`src/pipeline_completo.py`) e o arquivo do painel (`entregaveis/dashboard_cafeteria.pbix` ou `.png`/`.pdf`).
- Inclua um print do painel pronto no `README.md` da entrega.
- Tempo sugerido: 45 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Teste o `SELECT` com os dois `INNER JOIN` primeiro; quando funcionar, basta colocar `CREATE OR REPLACE VIEW vw_vendas_consolidadas AS` acima dele.

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Se o Power BI exibir um aviso sobre criptografia SSL ao conectar em `localhost`, clique em *OK* ou desative a exigência de criptografia nas configurações da fonte de dados.

??? tip "Pista 3: um ponto de atenção"

    Escolha o modo **Importar** (*Import*) ao carregar a view no Power BI para ter acesso rápido a todos os recursos visuais.

### Critérios de pronto

O desafio está concluído quando:

- [ ] A `VIEW` `vw_vendas_consolidadas` existe no PostgreSQL e retorna os dados cruzados.
- [ ] Os scripts estão na pasta `src/` e o painel (ou exportação visual) está em `entregaveis/`.
- [ ] O `README.md` contém um print do painel finalizado e os passos para rodar.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-extra/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Adicione um filtro interativo (segmentação de dados) por categoria de produto no painel.

---

## 4. Pergunta de pesquisa

### A pergunta

Qual é a diferença entre os modos **Importar (Import)** e **DirectQuery** ao conectar o Power BI ao PostgreSQL, e quando cada um deve ser usado?

### Por que essa pergunta

Escolher entre copiar dados para a memória do Power BI ou consultar o banco ao vivo define a velocidade do painel e a carga no servidor nos projetos da Pi Júnior.

### Por onde começar (opcional)

- Palavras-chave para buscar: `power bi import vs directquery postgresql`, `quando usar directquery power bi`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. Os arquivos em `src/`, `entregaveis/` e print no `README.md`, conforme os critérios de pronto.
2. Uma **nota em Markdown** com o modelo abaixo.

- **Onde entregar:** no seu **fork**, dentro da pasta `entregas/<seu-nome>/modulo-extra/`, abrindo um **Pull Request** para o repositório original com título `feat(modulo-extra): desafio final <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-extra/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-extra/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   ├── pipeline_completo.py
│   ├── criar_view.sql
│   └── requirements.txt
├── entregaveis/
│   └── dashboard_cafeteria.pbix
└── README.md
```

### Modelo da nota

````markdown
# Desafio Final: Pipeline Completo Python -> SQL -> Power BI: nota de [Seu Nome]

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
````



---
titulo: "Desafio Final: Pipeline Completo Python -> SQL -> Power BI"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "1h"
pre_requisitos: "Módulos 1 a 5 concluídos"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "13/12/2026"
---

# Desafio Final: Pipeline Completo Python -> SQL -> Power BI

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Integrar de ponta a ponta o fluxo `Python -> PostgreSQL -> Power BI` no ambiente Docker da Pi Júnior.
- Criar uma `VIEW` em SQL pelo VS Code para entregar os dados já cruzados e prontos para visualização.
- Conectar o Power BI Desktop (ou ferramenta visual equivalente) ao banco e construir indicadores claros em uma página.

---

## 1. Mapa do conceito

### O que é

Um pipeline completo liga três etapas: o **Python** trata e carrega os dados brutos, o **PostgreSQL** armazena e cruza as tabelas com segurança (usando uma `VIEW` como tabela virtual pronta), e o **Power BI** lê essa visão para exibir gráficos atualizados aos gestores.

### Por que importa na Pi Júnior

Este fluxo é o padrão dos projetos da trilha de **dashboards**, eliminando planilhas manuais e garantindo que os painéis entregues aos clientes sejam confiáveis e fáceis de manter.

### Como se conecta com o resto

- **Vem antes:** Consultas (`SELECT`, `GROUP BY`, `JOIN`), modelagem (`DDL`/`DML`), Docker CLI e ingestão com Python.
- **Vem depois:** Este é o fim da trilha.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| Pipeline de Dados | Sequência automatizada por onde o dado passa da coleta até o painel visual. |
| SQL `VIEW` | Consulta salva no banco que funciona como uma tabela virtual pronta para o BI. |
| Conector PostgreSQL | Recurso do Power BI que lê tabelas e views diretamente do banco via `localhost:5432`. |

---

## 2. Mínimo para começar

### O essencial

- **Camada Analítica (`CREATE VIEW`):** Salva um `JOIN` entre `vendas`, `clientes` e `produtos` no banco.
- **Camada Visual (Power BI Desktop):** Conecta em `localhost:5432` (banco `cafeteria_pi`) e carrega a `VIEW`.
- **Alternativa Linux/macOS:** Caso não utilize Windows/Power BI Desktop, gere o painel visual em PNG/PDF usando Python (`matplotlib` ou `plotly`) lendo diretamente da `VIEW` do PostgreSQL.

### Preparação do ambiente

1. No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está ativo (`docker ps` ou `cd ambiente && docker compose up -d`) e conecte-se ao banco `cafeteria_pi` pelo painel da extensão oficial **PostgreSQL** (da Microsoft).
2. No Windows, tenha o **Power BI Desktop** instalado ([powerbi.microsoft.com/pt-br/downloads](https://www.microsoft.com/pt-br/power-platform/products/power-bi/downloads)).

**Como conferir que deu certo:** no Power BI Desktop, acesse *Obter dados -> Banco de dados PostgreSQL* e confirme a janela pedindo servidor (`localhost:5432`) e banco de dados (`cafeteria_pi`).

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [Documentação PostgreSQL — `CREATE VIEW`](https://www.postgresql.org/docs/current/sql-createview.html) | documentação oficial | en | 7 min | **Essencial:** conferir a sintaxe `CREATE OR REPLACE VIEW nome AS SELECT ...`. |
| [Microsoft Learn — Conectar ao PostgreSQL no Power BI](https://learn.microsoft.com/pt-br/power-query/connectors/postgresql) | documentação oficial | pt | 8 min | **Essencial:** seguir os passos de conexão com servidor `localhost:5432` e banco `cafeteria_pi`. |
| [Microsoft Learn — Criar seu primeiro relatório no Power BI](https://learn.microsoft.com/pt-br/power-bi/fundamentals/desktop-getting-started) | tutorial | pt | 15 min | **Aprofundamento opcional:** revisar criação de cartões de KPI e gráficos básicos. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está ativo, conectado no VS Code e pronto para o Power BI (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

Chegou a hora de entregar a visão executiva da cafeteria unindo tudo o que você construiu nos módulos anteriores.

### Enunciado

No VS Code, monte o fluxo completo `Python -> SQL -> Power BI` no banco `cafeteria_pi`:

1. Garanta que os dados novos do Módulo 5 estejam carregados na tabela `vendas` pelo seu script Python.
2. Crie no banco uma `VIEW` chamada `vw_vendas_consolidadas` cruzando `vendas`, `clientes` e `produtos` (com nome do cliente, cidade, produto, categoria, quantidade, valor total e data).
3. Conecte o Power BI Desktop (ou script visual equivalente no Linux/macOS) à `vw_vendas_consolidadas` e monte um painel de 1 página contendo **1 cartão de faturamento total** e **2 gráficos** (ex.: faturamento por categoria e por cidade).

### Requisitos e restrições

- Entregue o script SQL da view (`entregas/<seu-nome>/modulo-extra/src/criar_view.sql`), o script Python (`entregas/<seu-nome>/modulo-extra/src/pipeline_completo.py`), o `requirements.txt` e o arquivo do painel (`entregas/<seu-nome>/modulo-extra/entregaveis/dashboard_cafeteria.pbix` ou `.png`/`.pdf`).
- Inclua um print do painel pronto no `README.md` da entrega.
- Tempo sugerido: 45 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Teste o `SELECT` com os dois `INNER JOIN` primeiro no editor SQL do VS Code (`Ctrl + Shift + E` ou botão **Play**); quando funcionar, adicione `CREATE OR REPLACE VIEW vw_vendas_consolidadas AS` acima dele e atualize a pasta **Views** no painel lateral da extensão PostgreSQL para conferir.

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Ao conectar o Power BI em `localhost`, selecione autenticação **Banco de Dados** (*Database*) com usuário `pi_trainee` e senha `pi_password`. Se aparecer um aviso sobre criptografia SSL, clique em *OK* ou desative a exigência de criptografia nas configurações da fonte de dados.

??? tip "Pista 3: um ponto de atenção"

    Escolha o modo **Importar** (*Import*) ao carregar a view no Power BI para ter acesso rápido a todos os recursos visuais.

### Critérios de pronto

O desafio está concluído quando:

- [ ] A `VIEW` `vw_vendas_consolidadas` existe no PostgreSQL (visível na extensão PostgreSQL do VS Code) e retorna os dados cruzados.
- [ ] Os scripts estão na pasta `entregas/<seu-nome>/modulo-extra/src/` e o painel (ou exportação visual) está em `entregas/<seu-nome>/modulo-extra/entregaveis/`.
- [ ] O `README.md` da entrega contém um print do painel finalizado e os passos para rodar.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-extra/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Adicione um filtro interativo (segmentação de dados) por categoria de produto no painel.

---

## 4. Pergunta de pesquisa

### A pergunta

Qual é a diferença entre os modos **Importar (Import)** e **DirectQuery** ao conectar o Power BI ao PostgreSQL, e quando cada um deve ser usado?

### Por que essa pergunta

Escolher entre copiar dados para a memória do Power BI ou consultar o banco ao vivo define a velocidade do painel e a carga no servidor nos projetos da Pi Júnior.

### Por onde começar (opcional)

- Palavras-chave para buscar: `power bi import vs directquery postgresql`, `quando usar directquery power bi`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. Os arquivos em `src/`, `entregaveis/` e print no `README.md`, conforme os critérios de pronto.
2. Uma **nota em Markdown** com o modelo abaixo.

- **Onde entregar:** no seu **fork**, dentro da pasta `entregas/<seu-nome>/modulo-extra/`, abrindo um **Pull Request** para o repositório original com título `feat(modulo-extra): desafio final <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-extra/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-extra/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   ├── pipeline_completo.py
│   ├── criar_view.sql
│   └── requirements.txt
├── entregaveis/
│   └── dashboard_cafeteria.pbix
└── README.md
```

### Modelo da nota

```markdown
# Desafio Final: Pipeline Completo Python -> SQL -> Power BI: nota de [Seu Nome]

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