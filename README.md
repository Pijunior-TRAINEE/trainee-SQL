# Trainee-sql

Material didático (MkDocs) e repositório de entregas do Programa de Trainee da diretoria de Projetos da **Pi Júnior UFMG**.

Este repositório concentra a trilha de **SQL e Bancos de Dados Relacionais** (Semana 2), cobrindo consultas analíticas (`SELECT`, `WHERE`, `GROUP BY`, `JOIN`), modelagem relacional (DER, `DDL` e `DML`), ambientes containerizados com Docker via terminal e integração ponta a ponta no fluxo **Python -> SQL -> Visualização de Dados** (preparando a base para aplicações com **Streamlit**).

Acesse o conteúdo formatado online: **[trainee-sql](https://pijunior-trainee.github.io/trainee-SQL/).**

---

## Ambiente de Trabalho (VS Code + Docker + PostgreSQL)

Todo o fluxo de desenvolvimento da trilha é centralizado no **VS Code** (IDE única) e no **Docker via terminal** (sem necessidade de Docker Desktop ou ferramentas externas como DBeaver).

### 1. Subindo o banco de dados (`cafeteria_pi`)

1. Abra a pasta do repositório no **VS Code** (`code .`) e abra o **Terminal Integrado** (`Ctrl + '`).
2. Entre na pasta `ambiente/` e inicie o container do PostgreSQL 16 em segundo plano:

   ```bash
   cd ambiente
   docker compose up -d
   ```

3. Verifique se o container está ativo e se as tabelas iniciais (`clientes`, `produtos` e `vendas`) foram criadas:

   ```bash
   docker ps
   docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi -c "\dt"
   ```

### 2. Conectando no VS Code

1. Na aba de **Extensões** do VS Code (`Ctrl + Shift + X`), instale a extensão oficial **PostgreSQL** (publicada pela **Microsoft**).
2. Clique no ícone do **elefante (PostgreSQL)** na barra lateral esquerda, clique em **`+` (Add Connection)** e preencha os parâmetros abaixo:

| Campo (VS Code) | Valor |
| :--- | :--- |
| **SERVER NAME** | `localhost` |
| **PORT** | `5432` |
| **AUTHENTICATION TYPE** | `Password` |
| **USER NAME** | `pi_trainee` |
| **PASSWORD** | `pi_password` *(marque **SAVE PASSWORD**)* |
| **DATABASE NAME** | `cafeteria_pi` |
| **CONNECTION NAME** | `cafeteria_pi` |

*(Para conexões via scripts **Python**, utilize a string: `postgresql+psycopg2://pi_trainee:pi_password@localhost:5432/cafeteria_pi`).*

### 3. Comandos úteis no terminal

Execute os comandos `docker compose` sempre dentro da pasta `ambiente/`:

- Pausar o banco ao terminar de estudar (libera memória RAM e mantém os dados salvos):

  ```bash
  docker compose stop
  ```

- Resetar o banco para o estado original (apaga alterações e reexecuta o `init.sql`):

  ```bash
  docker compose down -v && docker compose up -d
  ```

- Abrir o terminal SQL interativo (`psql`) diretamente dentro do container:

  ```bash
  docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi
  ```

---

## Como entregar suas atividades (Fluxo de Fork + Pull Request)

Você não deve alterar os arquivos dentro de `docs/` (material didático oficial), `ambiente/` ou `dados/`. Todas as suas entregas e resoluções dos desafios abertos devem ficar isoladas dentro da sua pasta pessoal em `entregas/`.

### Passo a passo

1. Faça um **Fork** deste repositório para a sua conta pessoal do GitHub.
2. Clone o seu fork no seu terminal e crie uma branch específica para o módulo que vai entregar:

   ```bash
   git clone [https://github.com/](https://github.com/)<seu-usuario>/trainee-SQL.git
   cd trainee-SQL
   git checkout -b feat/s02-m01-<seu-nome>
   ```

   *(Troque `m01` pelo código do módulo atual, ex.: `m02`, `m05`, `m-extra`)*

3. Crie a estrutura da sua entrega dentro de `entregas/<seu-nome>/modulo-XX/`. Siga a estrutura padrão exigida nos desafios:

   ```text
   entregas/<seu-nome>/modulo-XX/
   ├── docs/
   │   └── nota-<seu-nome>.md             # Nota em Markdown com reflexão e resposta de pesquisa
   ├── src/                               # Scripts SQL (.sql), scripts Python (.py) e requirements.txt
   │   └── .gitkeep                       # Mantenha a pasta mesmo em desafios sem código
   ├── entregaveis/                       # Diagramas DER (.png, .mmd) e gráficos/painéis (.png, .html)
   │   └── .gitkeep
   └── README.md                          # Apresentação da entrega, prints e passos para reproduzir
   ```

4. Commit e Push seguindo o padrão de *Conventional Commits*:

   ```bash
   git add entregas/<seu-nome>/
   git commit -m "feat(s02-m01): adiciona entrega do módulo 1 de sql"
   git push -u origin feat/s02-m01-<seu-nome>
   ```

5. Abra um **Pull Request** da sua branch para a `main` do repositório oficial da Pi Júnior, preenchendo com cuidado o template automático de PR.

---

## Rodar a documentação localmente (com `uv`)

Caso queira visualizar o site didático localmente no seu computador antes de abrir um PR, ou se estiver contribuindo com melhorias para os módulos:

```bash
uv sync
uv run mkdocs serve
```

O site abrirá em `http://127.0.0.1:8000`. Para validar o build (construção) do site exatamente como a automação (CI) faz no GitHub:

```bash
uv run mkdocs build --strict
```

---

## Estrutura do repositório

```text
.
├── .github/                  # Workflows de CI/Pages e template de Pull Request
├── ambiente/                 # Infraestrutura Docker do banco de dados (não alterar nas entregas)
│   ├── docker-compose.yml    # Configuração do container PostgreSQL 16
│   └── init.sql              # Criação automática das tabelas e dados iniciais da cafeteria
├── dados/                    # Bases brutas para os exercícios de ingestão (não alterar nas entregas)
│   └── vendas_novas_loja.csv # Arquivo CSV sujo para limpeza com Python (Módulos 5 e Extra)
├── docs/                     # Material didático publicado no GitHub Pages (não alterar nas entregas)
│   ├── index.md              # Guia de instalação (Docker CLI + VS Code) e visão geral da trilha
│   └── semana-02/            # Trilha de SQL (index, Módulos 1 a 5 + Desafio Final)
├── entregas/                 # Diretório exclusivo para as entregas dos trainees via Fork + PR
│   └── .gitkeep
├── mkdocs.yml                # Configuração de navegação e plugins do MkDocs
├── pyproject.toml            # Dependências e configuração do projeto gerenciadas pelo uv
├── uv.lock                   # Lockfile determinístico do uv
└── README.md                 # Este arquivo
```