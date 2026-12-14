---
titulo: "Criando Tabelas e Manipulando Dados (DDL e DML Básico)"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "40 min"
pre_requisitos: "Módulos 1, 2 e 3"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "13/12/2026"
---

# Criando Tabelas e Manipulando Dados (DDL e DML Básico)

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Criar tabelas escolhendo tipos de dados básicos (`SERIAL`, `VARCHAR`, `DECIMAL`, `INT`) e definindo `PRIMARY KEY` e `FOREIGN KEY`.
- Inserir, atualizar e remover registros com segurança usando `INSERT INTO`, `UPDATE` e `DELETE` acompanhados de `WHERE`.

---

## 1. Mapa do conceito

### O que é

Além de ler dados, o SQL permite construir a estrutura do banco e alterar seu conteúdo. Esses comandos se dividem em **DDL** (cria ou altera a estrutura das tabelas, como `CREATE TABLE`) e **DML** (insere, edita ou apaga linhas lá dentro, como `INSERT`, `UPDATE` e `DELETE`).

### Por que importa na Pi Júnior

Quando um projeto de **web scraping** ou **dashboards** começa, o time precisa criar as tabelas que vão receber os dados coletados. Definir tipos e chaves corretamente impede que dados inválidos ou órfãos entrem no sistema.

### Como se conecta com o resto

- **Vem antes:** Leitura, agrupamento e junção de dados (`SELECT`, `GROUP BY`, `JOIN`).
- **Vem depois:** Carga automatizada via Python e entendimento do `init.sql`.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| DDL | Comandos que definem a estrutura das tabelas (`CREATE TABLE`, `ALTER TABLE`, `DROP TABLE`). |
| DML | Comandos que manipulam registros dentro das tabelas (`INSERT`, `UPDATE`, `DELETE`). |
| `SERIAL` | Tipo inteiro do PostgreSQL que gera IDs sequenciais automáticos (`1, 2, 3...`). |
| Constraint | Regra de proteção na coluna, como `NOT NULL` (obrigatório) e `REFERENCES` (chave estrangeira). |

---

## 2. Mínimo para começar

### O essencial

- **Criar tabelas (`CREATE TABLE`):** Define colunas, tipos (`INT`, `VARCHAR(100)`, `DECIMAL(10,2)`, `DATE`) e chaves.
- **Inserir dados (`INSERT INTO`):** Adiciona novas linhas respeitando os tipos e chaves estrangeiras existentes.
- **Alterar e apagar (`UPDATE` e `DELETE`):** Devem sempre vir com `WHERE` para não modificar ou apagar a tabela inteira.

### Preparação do ambiente

No terminal integrado do **VS Code** (`Ctrl + '`), confirme que o container `pi_junior_sql` está rodando (`docker ps`). Caso esteja parado, suba-o na pasta `ambiente/` com `docker compose up -d`. Você pode executar seus comandos diretamente pelo editor SQL da extensão oficial **PostgreSQL** (da Microsoft) no VS Code ou rodar um arquivo `.sql` pelo terminal com `psql`.

**Como conferir que deu certo:** conecte-se ao banco `cafeteria_pi` pelo painel da extensão **PostgreSQL** no VS Code (confirmando que `cafeteria_pi` aparece ativo na barra de status inferior do editor) ou execute no terminal integrado:

```bash
docker exec -it pi_junior_sql psql -U pi_trainee -d cafeteria_pi -c "SELECT current_database();"
```

O retorno deve ser `cafeteria_pi`.

### Referências curadas

| Recurso | Tipo | Idioma | Tempo | O que aproveitar |
| :--- | :--- | :--- | :--- | :--- |
| [SQLBolt — Lessons 13, 14 e 15: INSERT, UPDATE e DELETE](https://sqlbolt.com/lesson/inserting_rows) | tutorial | en | 10 min | **Essencial:** fazer os exercícios rápidos de inserção (Lesson 13), atualização (Lesson 14) e remoção segura (Lesson 15). |
| [SQLBolt — Lesson 16: Creating tables](https://sqlbolt.com/lesson/creating_tables) | tutorial | en | 8 min | **Essencial:** entender a sintaxe do `CREATE TABLE`, tipos de dados e chaves. |
| [Documentação PostgreSQL — Creating a New Table](https://www.postgresql.org/docs/current/tutorial-table.html) | documentação oficial | en | 15 min | **Aprofundamento opcional:** ler a seção *2.3. Creating a New Table* na documentação oficial. |

### Estou pronto para o desafio?

- [ ] Consigo explicar com minhas palavras o que o mapa do conceito descreve.
- [ ] Meu container Docker está ativo e conectado no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

A cafeteria decidiu controlar também os fornecedores dos seus insumos (como grãos de café e embalagens) dentro do banco `cafeteria_pi`.

### Enunciado

Conectado ao banco `cafeteria_pi` pelo VS Code, escreva um script SQL (`entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql`) que execute em sequência:

1. Crie duas tabelas relacionadas: `fornecedores` (`id_fornecedor` PK, `nome` obrigatório, `cidade`) e `insumos` (`id_insumo` PK, `id_fornecedor` FK, `nome` obrigatório, `custo_unitario`).
2. Insira 2 fornecedores e 3 insumos ligados a eles.
3. Atualize o `custo_unitario` de um dos insumos usando `UPDATE ... WHERE` e apague um insumo de teste usando `DELETE ... WHERE`.

### Requisitos e restrições

- Salve o script comentado no arquivo `entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql`.
- Todo `UPDATE` e `DELETE` deve obrigatoriamente usar `WHERE`.
- O script deve rodar do início ao fim sem erros no PostgreSQL.
- Tempo sugerido: 30 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    Crie e popule primeiro a tabela `fornecedores`, pois `insumos` depende do `id_fornecedor` para a chave estrangeira funcionar.

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Coloque `DROP TABLE IF EXISTS insumos, fornecedores;` no topo do script para poder reexecutar seus testes livremente sem erro de tabela duplicada.

??? tip "Pista 3: um ponto de atenção"

    Use `SERIAL PRIMARY KEY` nas colunas de ID para não precisar digitar os números de identificação manualmente no `INSERT`. No VS Code, execute o script pelo botão verde de **Play** (`Ctrl + Shift + E`) e clique em **Refresh** na pasta `Tables` do painel lateral do PostgreSQL para visualizar as novas tabelas — ou rode pelo terminal com `docker exec -i pi_junior_sql psql -U pi_trainee -d cafeteria_pi < entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql`.

### Critérios de pronto

O desafio está concluído quando:

- [ ] O arquivo `entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql` roda sem erros e cria/manipula as duas tabelas.
- [ ] O trabalho está no seu fork, dentro de `entregas/<seu-nome>/modulo-04/`, com Pull Request aberto para o repositório original.
- **Extensão (opcional):** Adicione uma restrição `CHECK (custo_unitario > 0)` na tabela `insumos` para impedir valores negativos ou zerados.

---

## 4. Pergunta de pesquisa

### A pergunta

Por que rodar um `UPDATE` ou `DELETE` sem `WHERE` é tão arriscado, e como o uso de transações (`BEGIN`, `ROLLBACK` e `COMMIT`) protege o banco contra erros humanos?

### Por que essa pergunta

Nos projetos da Pi Júnior, operar bancos em produção exige segurança; transações permitem desfazer alterações acidentais antes que sejam gravadas definitivamente.

### Por onde começar (opcional)

- Palavras-chave para buscar: `postgresql transactions begin commit rollback`, `update without where sql`.

### Como responder

Escreva de 3 a 6 linhas na sua nota (seção 5) contendo:

1. a resposta, com suas palavras;
2. as fontes consultadas (com link);
3. se possível, como você testou a resposta na prática.

---

## 5. Entregável documentado

### O que entregar

1. O arquivo `src/ddl_dml_cafeteria.sql`, conforme os critérios de pronto.
2. Uma nota em Markdown com o modelo abaixo.

- **Onde entregar:** no seu fork, dentro da pasta `entregas/<seu-nome>/modulo-04/`, abrindo um Pull Request para o repositório original com título `docs(modulo-04): entrega <seu-nome>`.
- **Nome do arquivo:** `entregas/<seu-nome>/modulo-04/docs/nota-<seu-nome>.md`

### Estrutura de arquivos sugerida

```text
entregas/<seu-nome>/modulo-04/
├── docs/
│   └── nota-<seu-nome>.md
├── src/
│   └── ddl_dml_cafeteria.sql
├── entregaveis/
│   └── .gitkeep
└── README.md
```

### Modelo da nota

```markdown
# Criando Tabelas e Manipulando Dados (DDL e DML Básico): nota de [Seu Nome]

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