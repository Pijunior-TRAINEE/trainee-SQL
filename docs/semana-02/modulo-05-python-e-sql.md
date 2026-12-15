---
titulo: "Persistindo Dados Limpos com Python e SQL"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "40 min"
pre_requisitos: "Módulos 1 a 4 e noções básicas de Python (pandas)"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "15/12/2026"
---

# Persistindo Dados Limpos com Python e SQL

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Conectar um script Python ao banco PostgreSQL em container Docker usando `SQLAlchemy` e `pandas`.
- Limpar um arquivo CSV simples em Python e gravar os dados na tabela `vendas` sem apagar o histórico.

---

## 1. Mapa do conceito

### O que é

Na prática, ninguém digita dezenas de `INSERT INTO` à mão. Usamos o **Python** como uma ponte automática que lê arquivos brutos (como CSVs exportados de sistemas), corrige formatos bagunçados e envia os dados limpos diretamente para o **PostgreSQL**.

### Por que importa na Pi Júnior

Este é o elo central da trilha de dados: scripts de **web scraping** ou automação limpam os dados em Python e os salvam no banco relacional para alimentar **painéis analíticos e aplicações web (como Streamlit)**.

### Como se conecta com o resto

- **Vem antes:** Modelagem relacional, consultas e manipulação de dados em SQL.
- **Vem depois:** Desafio final unindo Python, SQL e visualização de dados.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| String de Conexão | Endereço com usuário, senha, host, porta e banco para o Python achar o PostgreSQL. |
| `to_sql()` | Método do `pandas` que envia um DataFrame diretamente para uma tabela SQL. |
| `init.sql` | Script SQL executado pelo container Docker na primeira inicialização do banco. |

---

## 2. Mínimo para começar

### O essencial

- **String de conexão PostgreSQL:** `postgresql+psycopg2://pi_trainee:pi_password@localhost:5432/cafeteria_pi`.
- **Gravar sem apagar (`if_exists="append"`):** Adiciona as novas linhas ao final da tabela existente, sempre passando `index=False`.
- **Como o ambiente sobe:** Abra `ambiente/docker-compose.yml` e `ambiente/init.sql` no Explorador do VS Code (`Ctrl + Shift + E`) para ver como o Docker inicializa o banco automaticamente.

### Preparação do ambiente

1. No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está rodando (`docker ps`). Se precisar religá-lo, entre em `ambiente/` e rode `docker compose up -d`.
2. Crie um ambiente virtual (ou ative o ambiente `uv` do repositório) e instale as bibliotecas pelo terminal integrado:

```bash
python -m venv .venv
source .venv/bin/activate  # No Windows (PowerShell): .venv\Scripts\Activate.ps1
pip install pandas sqlalchemy psycopg2-binary
```
3. Instale as bibliotecas no seu ambiente Python pelo terminal integrado:

```bash
pip install pandas sqlalchemy psycopg2-binary
```

**Como conferir que deu certo:** execute `python -c "import pandas, sqlalchemy, psycopg2; print('OK')"` no terminal integrado do VS Code e confirme a saída `OK`. Deixe também a conexão `cafeteria_pi` aberta no painel da extensão oficial **PostgreSQL** (da Microsoft) no VS Code para conferir os dados inseridos.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [Documentação Pandas — DataFrame.to_sql](https://pandas.pydata.org/docs/reference/api/pandas.DataFrame.to_sql.html) | documentação oficial | en | 8 min | **Essencial:** conferir os parâmetros `name`, `con`, `if_exists="append"` e `index=False`. |
| [Documentação SQLAlchemy — PostgreSQL Engine](https://docs.sqlalchemy.org/en/20/dialects/postgresql.html) | documentação oficial | en | 7 min | **Essencial:** conferir o formato da string de conexão com `psycopg2`. |
| [Docker Hub — Postgres Initialization Scripts](https://hub.docker.com/_/postgres) | documentação oficial | en | 10 min | **Aprofundamento opcional:** ler a seção *Initialization scripts* para entender o `/docker-entrypoint-initdb.d/`. |
| [W3Schools — Pandas Cleaning Data](https://www.w3schools.com/python/pandas/pandas_cleaning.asp) | tutorial | en | 15 min | **Aprofundamento opcional:** revisar métodos de limpeza de strings e valores nulos no `pandas`. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu ambiente Python e meu container Docker estão ativos e conectados no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

A cafeteria enviou um pequeno arquivo CSV (`dados/vendas_novas_loja.csv`) com vendas recentes que precisam ser limpas e adicionadas à tabela `vendas` do PostgreSQL.

### Enunciado

No VS Code, crie um script Python (`entregas/<seu-nome>/modulo-05/src/ingestao_vendas.py`) que leia `dados/vendas_novas_loja.csv`, ajuste os tipos e nomes das colunas para baterem com a tabela `vendas` do banco `cafeteria_pi` e insira os registros no PostgreSQL sem apagar os dados anteriores.

### Requisitos e restrições

- Salve o script em `entregas/<seu-nome>/modulo-05/src/ingestao_vendas.py` e inclua o arquivo `entregas/<seu-nome>/modulo-05/src/requirements.txt` com as dependências usadas.
- Use `if_exists="append"` e `index=False` no envio ao banco.
- Tempo sugerido: 30 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Abra `ambiente/init.sql` no VS Code ou expanda as colunas da tabela `vendas` no painel lateral da extensão PostgreSQL para conferir os nomes e tipos exatos (`id_cliente`, `id_produto`, `quantidade`, `valor_total`, `data_venda`).

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Use `pd.to_numeric()` e `.str.replace()` caso algum valor monetário venha com vírgula ou símbolo `"R$"`.

??? tip "Pista 3: um ponto de atenção"

    Não inclua a coluna `id_venda` no DataFrame enviado, pois o PostgreSQL a gera automaticamente via `SERIAL`.

### Critérios de pronto

O desafio está concluído quando:

- [ ] O script `entregas/<seu-nome>/modulo-05/src/ingestao_vendas.py` roda sem erros pelo terminal do VS Code e aumenta o total de linhas ao consultar `SELECT COUNT(*) FROM vendas;` na extensão PostgreSQL.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-05/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Imprima no terminal o total de linhas inseridas e o novo faturamento total da tabela `vendas` logo após a carga.

---

## 4. Pergunta de pesquisa

### A pergunta

Qual é a diferença entre usar `if_exists="append"` e `if_exists="replace"` no `to_sql()` do `pandas`, e por que `replace` pode quebrar chaves estrangeiras no PostgreSQL?

### Por que essa pergunta

Usar `replace` em projetos reais da Pi Júnior destrói a estrutura original da tabela, apagando chaves e desconectando relatórios.

### Por onde começar (opcional)

- Palavras-chave para buscar: `pandas to_sql append vs replace`, `to_sql replace drops constraints postgresql`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. Os arquivos `src/ingestao_vendas.py` e `src/requirements.txt`, conforme os critérios de pronto.
2. Uma nota em Markdown com o modelo abaixo.

- **Onde entregar:** no seu fork, dentro da pasta `entregas/<seu-nome>/modulo-05/`, abrindo um Pull Request para o repositório original com título `docs(modulo-05): entrega <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-05/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-05/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   ├── ingestao_vendas.py
│   └── requirements.txt
├── entregaveis/
│   └── .gitkeep
└── README.md
```

### Modelo da nota

```markdown
# Persistindo Dados Limpos com Python e SQL: nota de [Seu Nome]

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