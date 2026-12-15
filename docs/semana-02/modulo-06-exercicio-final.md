---
titulo: "Desafio Final: Pipeline Completo Python, SQL e Visualização"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "1h"
pre_requisitos: "Módulos 1 a 5 concluídos"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "15/12/2026"
---

# Desafio Final: Pipeline Completo Python, SQL e Visualização

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Integrar de ponta a ponta o fluxo `Python -> PostgreSQL -> Visualização de Dados` no ambiente Docker da Pi Júnior.
- Criar uma `VIEW` em SQL pelo VS Code para entregar os dados já cruzados e prontos para análise.
- Consultar a `VIEW` pelo Python (`pd.read_sql`) e gerar um painel visual estático (`.png` com `matplotlib`) ou interativo (`.html` com `plotly`), estruturando a base para futuras aplicações em **Streamlit**.

---

## 1. Mapa do conceito

### O que é

Um pipeline completo liga três etapas dentro de um fluxo automatizado: o **Python** trata e carrega os dados brutos, o **PostgreSQL** armazena e cruza as tabelas com segurança (usando uma `VIEW` como tabela virtual pronta), e um script de visualização em **Python** (`matplotlib` ou `plotly`) consome essa visão para gerar gráficos limpos em imagem (`.png`) ou página web interativa (`.html`).

### Por que importa na Pi Júnior

Manter o pipeline 100% em **Python + PostgreSQL** elimina problemas de incompatibilidade entre sistemas operacionais (Linux, macOS e Windows), dispensa instalação de ferramentas pesadas de BI e deixa o código prontinho para ser plugado em dashboards interativos feitos com **Streamlit** nos projetos da Pi Júnior.

### Como se conecta com o resto

- **Vem antes:** Modelagem relacional (`DER`), consultas (`SELECT`, `GROUP BY`, `JOIN`), `DDL`/`DML`, Docker CLI e ingestão com Python.
- **Vem depois:** Aplicações interativas em **Streamlit** e projetos reais de consultoria na Pi Júnior.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| Pipeline de Dados | Sequência automatizada por onde o dado passa da coleta até a visualização final. |
| SQL `VIEW` | Consulta salva no banco que funciona como uma tabela virtual pronta para consumo. |
| `pd.read_sql()` | Função do `pandas` que executa uma consulta SQL ou lê uma `VIEW` direto para um DataFrame. |
| Painel Estático / HTML | Exportação visual gerada por código Python em imagem (`.png`) ou página web interativa (`.html`). |

---

## 2. Mínimo para começar

### O essencial

- **Camada Analítica (`CREATE VIEW`):** Salva um `JOIN` entre `vendas`, `clientes` e `produtos` no banco.
- **Leitura no Python (`pd.read_sql`):** Consulta `SELECT * FROM vw_vendas_consolidadas` usando a engine do `SQLAlchemy`.
- **Camada Visual (100% Python):** Você pode escolher entre duas abordagens leves (sem instalar programas externos):
  - **Opção A — Imagem estática (`.png`) com `matplotlib`:** Ideal para relatórios rápidos; usa `plt.subplots()` para organizar KPIs e gráficos em uma única imagem e salva com `plt.savefig()`.
  - **Opção B — Página web interativa (`.html`) com `plotly`:** Gera gráficos interativos (com zoom e hover ao passar o mouse) e exporta tudo em um único arquivo `.html` (`fig.write_html()`) que abre direto no navegador.

### Preparação do ambiente

1. No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está ativo (`docker ps` ou `cd ambiente && docker compose up -d`) e conecte-se ao banco `cafeteria_pi` pelo painel da extensão oficial **PostgreSQL** (da Microsoft).
2. No mesmo terminal integrado do VS Code, instale as bibliotecas de visualização em Python:

```bash
pip install pandas sqlalchemy psycopg2-binary matplotlib plotly
```

**Como conferir que deu certo:** execute `python -c "import pandas, sqlalchemy, matplotlib, plotly; print('OK')"` no terminal e confirme a saída `OK`.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [Documentação PostgreSQL — `CREATE VIEW`](https://www.postgresql.org/docs/current/sql-createview.html) | documentação oficial | en | 7 min | **Essencial:** conferir a sintaxe `CREATE OR REPLACE VIEW nome AS SELECT ...`. |
| [Documentação Pandas — `pandas.read_sql`](https://pandas.pydata.org/docs/reference/api/pandas.read_sql.html) | documentação oficial | en | 7 min | **Essencial:** ler a `VIEW` do PostgreSQL diretamente para um DataFrame usando a engine do `SQLAlchemy`. |
| [Documentação Matplotlib — Pyplot Tutorial](https://matplotlib.org/stable/tutorials/pyplot.html) | tutorial | en | 12 min | **Essencial (Opção A):** criar gráficos de barras, títulos e exportar o painel em `.png` com `savefig`. |
| [Documentação Plotly — Interactive HTML Export in Python](https://plotly.com/python/interactive-html-export/) | documentação oficial | en | 8 min | **Aprofundamento (Opção B):** gerar gráficos interativos e salvar como arquivo `.html` independente. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está ativo, conectado no VS Code e as bibliotecas Python estão instaladas (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

Chegou a hora de entregar a visão executiva da cafeteria unindo tudo o que você construiu nos módulos anteriores, criando uma camada analítica limpa no PostgreSQL e um painel automatizado em Python pronto para evoluir para um app web no futuro.

### Enunciado

No VS Code, monte o fluxo completo `Python -> SQL -> Visualização` no banco `cafeteria_pi`:

1. Garanta que os dados novos do Módulo 5 estejam carregados na tabela `vendas` pelo seu script Python.
2. Crie no banco uma `VIEW` chamada `vw_vendas_consolidadas` cruzando `vendas`, `clientes` e `produtos` (com nome do cliente, cidade, produto, categoria, quantidade, valor total e data).
3. Crie um script Python (`entregas/<seu-nome>/modulo-extra/src/gerar_dashboard.py`) que consulte a `vw_vendas_consolidadas` via `pd.read_sql()` e gere um painel visual (`.png` com `matplotlib` ou `.html` com `plotly`) contendo **o indicador de faturamento total** e **2 gráficos** (ex.: faturamento por categoria e faturamento por cidade).

### Requisitos e restrições

- Entregue o script SQL da view (`entregas/<seu-nome>/modulo-extra/src/criar_view.sql`), o script Python (`entregas/<seu-nome>/modulo-extra/src/gerar_dashboard.py`), o `requirements.txt` e o painel gerado (`entregas/<seu-nome>/modulo-extra/entregaveis/dashboard_cafeteria.png` ou `dashboard_cafeteria.html`).
- Inclua uma captura de tela (print) do painel pronto no `README.md` da entrega.
- Tempo sugerido: 45 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Teste o `SELECT` com os dois `INNER JOIN` primeiro no editor SQL do VS Code (`Ctrl + Shift + E` ou botão **Play**); quando funcionar, adicione `CREATE OR REPLACE VIEW vw_vendas_consolidadas AS` acima dele e atualize a pasta **Views** no painel lateral da extensão PostgreSQL para conferir.

??? tip "Pista 2: montando o painel em PNG (`matplotlib`)"

    Use `fig, axes = plt.subplots(1, 2, figsize=(12, 5))` para desenhar os dois gráficos lado a lado e `fig.suptitle(f"Painel Cafeteria — Faturamento Total: R$ {total:,.2f}", fontsize=14, fontweight="bold")` para destacar o KPI principal no topo. Salve com `plt.savefig("entregaveis/dashboard_cafeteria.png", bbox_inches="tight", dpi=150)`.

??? tip "Pista 3: montando o painel interativo em HTML (`plotly`)"

    Se preferir gerar uma página web interativa, use `plotly.subplots.make_subplots` para combinar os gráficos e o KPI em uma figura e exporte com `fig.write_html("entregaveis/dashboard_cafeteria.html")`. Depois, basta abrir o arquivo `.html` no navegador.

### Critérios de pronto

O desafio está concluído quando:

- [ ] A `VIEW` `vw_vendas_consolidadas` existe no PostgreSQL (visível na extensão PostgreSQL do VS Code) e retorna os dados cruzados.
- [ ] Os scripts estão na pasta `entregas/<seu-nome>/modulo-extra/src/` e o painel (`.png` ou `.html`) está em `entregas/<seu-nome>/modulo-extra/entregaveis/`.
- [ ] O `README.md` da entrega contém um print do painel finalizado e os passos para rodar.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-extra/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Organize a geração dos gráficos em funções Python separadas (`criar_grafico_categoria(df)`, `criar_grafico_cidade(df)`) para facilitar o reaproveitamento direto em **Streamlit** (`st.pyplot()` ou `st.plotly_chart()`).

---

## 4. Pergunta de pesquisa

### A pergunta

Por que centralizar os cruzamentos (`JOIN`) em uma `VIEW` no PostgreSQL e consultá-la via `pd.read_sql()` é uma prática melhor do que puxar todas as tabelas brutas para o Python e fazer os cruzamentos em memória no `pandas`?

### Por que essa pergunta

Nos projetos da Pi Júnior, delegar filtragens e cruzamentos ao banco de dados reduz o consumo de memória RAM na aplicação Python/Streamlit e evita duplicar regras de negócio em vários scripts.

### Por onde começar (opcional)

- Palavras-chave para buscar: `sql views vs pandas merge performance`, `why use database views for analytics`.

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
│   ├── gerar_dashboard.py
│   ├── criar_view.sql
│   └── requirements.txt
├── entregaveis/
│   └── dashboard_cafeteria.png
└── README.md
```

### Modelo da nota

```markdown
# Desafio Final: Pipeline Completo Python, SQL e Visualização: nota de [Seu Nome]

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