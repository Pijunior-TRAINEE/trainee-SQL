---
titulo: "Primeiros Passos em Bancos de Dados e Consultas Básicas"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "50 min"
pre_requisitos: "nenhum (apenas noções básicas de terminal e Git)"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "13/12/2026"
---

# Primeiros Passos em Bancos de Dados e Consultas Básicas

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Explicar o que é um banco de dados relacional, uma tabela, uma linha e uma coluna.
- Instalar o Docker via terminal, subir o banco PostgreSQL pronto da Pi Júnior (`cafeteria_pi`) e conectá-lo no VS Code usando a extensão oficial da Microsoft.
- Escrever consultas simples com `SELECT`, `FROM`, `WHERE` e `ORDER BY` para filtrar e ordenar dados.

---

## 1. Mapa do conceito

### O que é

Um banco de dados relacional guarda informações organizadas em tabelas, de forma parecida com uma pasta cheia de planilhas do Excel. A diferença é que o banco suporta milhões de linhas sem travar, mantém regras rígidas para evitar dados bagunçados e responde a perguntas específicas em frações de segundo usando uma linguagem chamada **SQL**.

### Por que importa na Pi Júnior

Nos projetos de **dashboards**, os dados coletados de clientes ou sistemas precisam ficar armazenados em um banco estruturado antes de irem para o Power BI. Saber fazer buscas e filtros em SQL é o primeiro passo para extrair exatamente as informações que um painel precisa mostrar.

### Como se conecta com o resto

- **Vem antes:** Nenhum conhecimento prévio de banco de dados.
- **Vem depois:** Resumos com `GROUP BY`, cruzamento de tabelas com `JOIN`, criação de tabelas e integração no fluxo **Python → SQL → Power BI**.

### Vocabulário-chave

| Termo | O que significa |
| :--- | :--- |
| Banco de Dados | Sistema onde as informações ficam armazenadas de forma organizada e segura. |
| Tabela | Estrutura parecida com uma aba de planilha sobre um assunto específico (ex.: `produtos`). |
| Registro (Linha) | Cada item individual guardado dentro de uma tabela (ex.: um produto cadastrado). |
| Campo (Coluna) | Cada atributo guardado sobre aquele item (ex.: `nome`, `preco`, `categoria`). |
| Query (Consulta) | Pergunta escrita em SQL para buscar ou filtrar dados no banco. |

---

## 2. Mínimo para começar

### O essencial

Todo o seu fluxo de desenvolvimento acontece em duas ferramentas leves:

- **Docker (via terminal):** O repositório já traz um `docker-compose.yml` configurado que sobe um container isolado com o **PostgreSQL 16** em segundos, já populado com as tabelas e registros da cafeteria.
- **VS Code (IDE única):** Onde você abre o projeto, roda comandos Docker no terminal integrado, explora as tabelas do banco com a extensão oficial **PostgreSQL** (da Microsoft), escreve e executa seus scripts `.sql` e faz os commits para o GitHub.
- **Buscar e filtrar (`SELECT`, `FROM`, `WHERE`):** Escrever quais colunas exibir e filtrar apenas as linhas que atendem a uma condição.
- **Ordenar e limitar (`ORDER BY` e `LIMIT`):** Organizar resultados em ordem crescente (`ASC`) ou decrescente (`DESC`) e pegar apenas o topo da lista.

---

### Preparação do ambiente

#### Passo 1: Instalação das ferramentas

**1.1. VS Code e extensão PostgreSQL da Microsoft**

1. Baixe e instale o [Visual Studio Code](https://code.visualstudio.com/) para o seu sistema operacional.
2. Abra o VS Code, acesse a aba de **Extensões** (`Ctrl + Shift + X`), pesquise por **PostgreSQL** e instale a extensão oficial publicada pela **Microsoft** (ela já inclui o driver de conexão sem precisar instalar pacotes extras).
3. *(Para usuários Windows com WSL 2)* Instale também a extensão **WSL** da Microsoft para abrir seus arquivos do Linux diretamente no VS Code.

**1.2. Docker (apenas via terminal)**

Escolha as instruções do seu sistema operacional para instalar o motor do Docker sem precisar de interface gráfica:

- **Windows (via WSL 2 + Ubuntu):**
  1. Abra o PowerShell como Administrador, instale o Ubuntu no WSL 2 e reinicie o computador se solicitado:
     ```powershell
     wsl --install -d Ubuntu
     ```
  2. Abra o terminal do **Ubuntu** e instale o Docker Engine e o plugin Compose:
     ```bash
     sudo apt update
     sudo apt install -y docker.io docker-compose-v2
     ```
  3. Adicione seu usuário ao grupo do Docker (para não precisar digitar `sudo` toda vez) e inicie o serviço:
     ```bash
     sudo usermod -aG docker $USER
     sudo service docker start
     newgrp docker
     ```
     *(Nota: sempre que reiniciar o Windows, caso o Docker não esteja ativo, basta rodar `sudo service docker start` no Ubuntu).*

- **Linux (Ubuntu / Debian):**
  ```bash
  sudo apt update
  sudo apt install -y docker.io docker-compose-v2
  sudo usermod -aG docker $USER
  sudo systemctl enable --now docker
  newgrp docker
  ```

- **macOS (via Homebrew + Colima):**
  ```bash
  brew install docker docker-compose colima
  colima start
  ```

---

#### Passo 2: Subindo o banco de dados (`cafeteria_pi`)

1. Clone o seu fork do repositório e abra a pasta no VS Code:
   ```bash
   git clone <URL_DO_SEU_FORK>
   cd trainee-sql
   code .
   ```
2. Dentro do VS Code, abra o **Terminal Integrado** pressionando **`Ctrl + '`** (ou pelo menu superior **Terminal → Novo Terminal**).
3. Entre na pasta `ambiente/` e inicie o container do PostgreSQL em segundo plano (`-d`):
   ```bash
   cd ambiente
   docker compose up -d
   ```
   *(Na primeira execução, o Docker baixa a imagem do PostgreSQL 16 e executa automaticamente o arquivo `init.sql` para criar e preencher todas as tabelas).*

4. Valide no próprio terminal se o container está rodando:
   ```bash
   docker ps
   ```
   O container **`pi_junior_sql`** deve aparecer com status **`Up`** e mapeado na porta **`5432`**.

---

#### Passo 3: Conectando o banco de dados no VS Code

Com o container ativo, conecte a extensão da Microsoft ao PostgreSQL:

1. Na barra lateral esquerda do VS Code, clique no ícone do **elefante (PostgreSQL)** e depois no botão **`+` (Add Connection)** no topo do painel.
2. Na aba **Parameters**, preencha os campos da conexão exatamente com os dados abaixo:

| Campo | Valor | Observação |
| :--- | :--- | :--- |
| **SERVER NAME** | `localhost` | Endereço onde o container local está rodando |
| **PORT** | `5432` | Porta padrão do PostgreSQL |
| **AUTHENTICATION TYPE** | `Password` | Autenticação via usuário e senha |
| **USER NAME** | `pi_trainee` | Usuário configurado no Docker |
| **PASSWORD** | `pi_password` | Marque a caixa **SAVE PASSWORD** |
| **DATABASE NAME** | `cafeteria_pi` | Atenção: usa underline (`_`), não hífen |
| **CONNECTION NAME** | `cafeteria_pi` | Nome de identificação exibido na barra lateral |

3. Clique em **Connect**.

**Como conferir que deu certo:** a conexão `cafeteria_pi` aparecerá ativa no painel lateral do PostgreSQL. Ao expandir `cafeteria_pi → Databases → cafeteria_pi → Schemas → public → Tables`, você verá as tabelas **`clientes`**, **`produtos`** e **`vendas`**.

---

#### Passo 4: Como trabalhar e executar comandos no VS Code

1. **Explorar colunas e tipos:** No painel lateral do PostgreSQL, expanda cada tabela e abra a pasta **Columns** para conferir os nomes exatos e os tipos de dados de cada campo.
2. **Criar ou abrir um arquivo `.sql`:**
   - Para testes rápidos, clique com o botão direito sobre `cafeteria_pi` no painel lateral e escolha **New Query**.
   - Para trabalhar na sua entrega, abra a aba **Explorador de Arquivos** (`Ctrl + Shift + E`), navegue até `entregas/<seu-nome>/modulo-01/src/` e abra ou crie seu arquivo `.sql`. *(Caso o canto inferior direito da barra de status do VS Code mostre **Disconnected**, clique nele e selecione `cafeteria_pi`)*.
3. **Executar consultas SQL:**
   Escreva sua consulta (sempre finalizando com ponto e vírgula `;`):
   ```sql
   SELECT * FROM produtos;
   ```
   - Clique no botão verde de **Play (Execute Query)** no canto superior direito do editor ou pressione **`Ctrl + Shift + E`**.
   - Um painel de resultados abrirá mostrando a tabela retornada pelo PostgreSQL.
4. **Testar direto pelo terminal com `psql` (opcional):**
   Se quiser rodar um comando rápido direto no terminal integrado do VS Code sem abrir arquivos:
   ```bash
   docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi -c "SELECT * FROM produtos;"
   ```
5. **Versionar suas entregas:**
   Salve o arquivo (`Ctrl + S`) e envie suas alterações pelo terminal integrado do VS Code (`git add`, `git commit`, `git push`) para abrir seu Pull Request.

---

#### Passo 5: Comandos essenciais do Docker no dia a dia

Sempre execute os comandos abaixo dentro da pasta `ambiente/` no terminal integrado do VS Code:

- **Encerrar o banco ao terminar os estudos (libera memória RAM e mantém seus dados):**
  ```bash
  docker compose stop
  ```
- **Religar o banco no dia seguinte:**
  ```bash
  docker compose up -d
  ```
- **Acompanhar logs do PostgreSQL em tempo real (útil para depurar erros):**
  ```bash
  docker compose logs -f
  ```
- **Resetar o banco do zero (caso apague ou altere tabelas sem querer):**
  ```bash
  docker compose down -v && docker compose up -d
  ```
  *(Remove o container e o volume de dados e recria todas as tabelas originais a partir do `init.sql`).*

---

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [SQLBolt — Lesson 1: SELECT queries 101](https://sqlbolt.com/lesson/select_queries_introduction) | tutorial | en | 8 min | **Essencial:** fazer os exercícios interativos no navegador para praticar `SELECT` e `FROM`. |
| [SQLBolt — Lesson 2: Queries with constraints](https://sqlbolt.com/lesson/select_queries_with_constraints) | tutorial | en | 8 min | **Essencial:** praticar filtros com `WHERE`, comparações (`=`, `>`, `<`) e `AND`/`OR`. |
| [W3Schools — SQL ORDER BY e LIMIT](https://www.w3schools.com/sql/sql_orderby.asp) | tutorial | en | 10 min | **Aprofundamento opcional:** testar ordenação com `ASC`/`DESC` no botão *Try it Yourself*. |
| [Documentação PostgreSQL — SELECT](https://www.postgresql.org/docs/current/sql-select.html) | documentação oficial | en | 15 min | **Aprofundamento opcional:** ler os exemplos oficiais de consultas básicas no PostgreSQL. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está rodando e conectado no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar *(Escada de ajuda: leia a mensagem de erro do PostgreSQL → consulte a documentação → pesquise o erro → peça ajuda no canal da diretoria enviando o print da query e do erro)*.

---

## 3. Desafio aberto

### Contexto

A Pi Júnior está ajudando uma cafeteria local a analisar seu cardápio e histórico recente. O banco `cafeteria_pi` já está no ar com as tabelas `clientes`, `produtos` e `vendas`, e o gerente pediu três levantamentos rápidos.

### Enunciado

Conectado ao banco `cafeteria_pi` pelo VS Code, escreva e salve em um arquivo `.sql` as consultas que respondem às seguintes perguntas:

1. Quais são os nomes e preços dos produtos da categoria `'Bebidas'` que custam menos de R$ 15,00?
2. Quais clientes moram na cidade de `'Belo Horizonte'` (mostrando apenas nome e email)?
3. Quais são as 3 vendas de maior valor (`valor_total`) registradas na tabela `vendas`?

### Requisitos e restrições

- Salve as 3 consultas comentadas no arquivo `entregas/<seu-nome>/modulo-01/src/consultas_cafeteria.sql`.
- Selecione apenas as colunas pedidas em cada pergunta (evite `SELECT *`).
- Tempo sugerido: 30 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Expanda cada tabela no painel lateral do PostgreSQL no VS Code antes de filtrar para conferir os nomes exatos das colunas e como os textos estão escritos (maiúsculas e acentos).

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Para pegar apenas os 3 primeiros registros após ordenar do maior para o menor, pesquise o uso combinado de `ORDER BY ... DESC` com `LIMIT`.

??? tip "Pista 3: um ponto de atenção"

    Em SQL, textos ficam entre aspas simples (`'Bebidas'`), números ficam sem aspas (`15.00`) e cada consulta termina com ponto e vírgula (`;`).


### Critérios de pronto

O desafio está concluído quando:

- [ ] O arquivo `entregas/<seu-nome>/modulo-01/src/consultas_cafeteria.sql` existe e executa as 3 queries sem erros.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-01/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Adicione uma 4ª consulta listando produtos que **não** são da categoria `'Salgados'` com preço entre R$ 10,00 e R$ 20,00.

---

## 4. Pergunta de pesquisa

### A pergunta

Por que evitamos usar `SELECT *` em projetos reais de análise de dados e preferimos listar explicitamente o nome das colunas necessárias?

### Por que essa pergunta

Em projetos reais da Pi Júnior, tabelas podem ter dezenas de colunas e milhões de linhas; trazer apenas o necessário evita lentidão e falhas caso a estrutura da tabela mude.

### Por onde começar (opcional)

- Palavras-chave para buscar: `why avoid select star sql`, `boas praticas select * sql`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. O arquivo `src/consultas_cafeteria.sql`, conforme os critérios de pronto.
2. Uma nota em Markdown com o modelo abaixo.

- **Onde entregar:** no seu fork, dentro da pasta `entregas/<seu-nome>/modulo-01/`, abrindo um Pull Request para o repositório original com título `docs(modulo-01): entrega <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-01/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-01/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   └── consultas_cafeteria.sql
├── entregaveis/
│   └── .gitkeep
└── README.md
```

### Modelo da nota

```markdown
# Primeiros Passos em Bancos de Dados e Consultas Básicas: nota de [Seu Nome]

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
