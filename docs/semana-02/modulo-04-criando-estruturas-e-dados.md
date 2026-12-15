---
titulo: "Criando Tabelas e Manipulando Dados (DDL e DML Básico)"
trilha: "sql"
nivel: "iniciante"
tempo_estimado: "45 min"
pre_requisitos: "Módulos 1, 2 e 3"
autor: "Danilo Rocha"
revisor: ""
atualizado_em: "15/12/2026"
---

# Criando Tabelas e Manipulando Dados (DDL e DML Básico)

## Objetivos de aprendizagem

Ao final do módulo, o trainee será capaz de:

- Modelar e desenhar um **Diagrama Entidade-Relacionamento (DER)** simples com `PK`, `FK` e cardinalidades (`(1, 1)` e `(0, n)`) antes de escrever comandos SQL.
- Criar tabelas escolhendo tipos de dados básicos (`SERIAL`, `VARCHAR`, `DECIMAL`, `INT`) e definindo `PRIMARY KEY` e `FOREIGN KEY`.
- Inserir, atualizar e remover registros com segurança usando `INSERT INTO`, `UPDATE` e `DELETE` acompanhados de `WHERE`.

---

## 1. Mapa do conceito

### O que é

Antes de digitar qualquer comando `CREATE TABLE`, todo desenvolvedor faz a **modelagem inicial** do banco: desenha quais tabelas existirão, qual será a chave primária (`PK`) de cada uma e onde ficará a chave estrangeira (`FK`). Com o diagrama pronto, traduzimos o desenho para código SQL usando **DDL** (cria ou altera a estrutura das tabelas, como `CREATE TABLE`) e **DML** (insere, edita ou apaga linhas lá dentro, como `INSERT`, `UPDATE` e `DELETE`).

### Por que importa na Pi Júnior

Quando um projeto de **web scraping**, **automação** ou **dashboards** começa, o time precisa modelar e validar o esquema com o cliente antes de criar as tabelas no banco. Definir tipos e chaves corretamente desde o diagrama impede que dados inválidos ou órfãos entrem no sistema.

### Como se conecta com o resto

- **Vem antes:** Leitura de diagramas DER, agrupamento e junção de dados (`SELECT`, `GROUP BY`, `JOIN`).
- **Vem depois:** Carga automatizada via Python e entendimento completo do `init.sql`.

### Vocabulário-chave

| Termo | O que significa (em uma linha) |
| :--- | :--- |
| Modelagem Relacional | Etapa de planejar entidades, chaves (`PK`/`FK`) e cardinalidades (`(1, 1)` e `(0, n)`) antes de criar tabelas. |
| DDL | Comandos que definem a estrutura das tabelas (`CREATE TABLE`, `ALTER TABLE`, `DROP TABLE`). |
| DML | Comandos que manipulam registros dentro das tabelas (`INSERT`, `UPDATE`, `DELETE`). |
| `SERIAL` | Tipo inteiro do PostgreSQL que gera IDs sequenciais automáticos (`1, 2, 3...`). |
| Constraint | Regra de proteção na coluna, como `NOT NULL` (obrigatório) e `REFERENCES` (chave estrangeira). |

---

## 2. Mínimo para começar

### Como modelar antes de criar tabelas

Imagine que você precisa guardar **autores** e **livros** no banco. Antes de escrever SQL, desenhamos o diagrama seguindo o mesmo padrão visual do Módulo 3:

```mermaid
flowchart LR
    autores["autores<br>(PK: id_autor)"] ---|"(1, 1)"| escreve{"escreve"}
    escreve ---|"(0, n)"| livros["livros<br>(PK: id_livro | FK: id_autor)"]
```

Como transformar esse desenho em código SQL passo a passo:

1. **Identifique quem é `(1, 1)` e quem é `(0, n)`:**

    * **Lado `(1, 1)` (`autores`):** Cada livro cadastrado pertence a **1** autor.
    * **Lado `(0, n)` (`livros`):** Um autor pode ter **0** livros (acabou de ser cadastrado) ou **vários (`n`)** livros publicados.

2. **Aplique a regra de ouro de `PK` e `FK`:**

    * Toda tabela ganha sua própria **`PK`** (`id_autor` em `autores`, `id_livro` em `livros`).
    * A **`FK`** (`id_autor`) sempre vai para a tabela do lado **`(0, n)`** (`livros`), apontando para quem escreveu aquela obra.

3. **Traduza cada retângulo para um `CREATE TABLE`:**

    Crie sempre primeiro a tabela do lado `(1, 1)` (`autores`) e depois a tabela que recebe a `FK` (`livros`):

    ```sql
    -- 1º: Tabela do lado (1, 1)
    CREATE TABLE autores (
        id_autor SERIAL PRIMARY KEY,
        nome VARCHAR(100) NOT NULL
    );

    -- 2º: Tabela do lado (0, n) que recebe a FK
    CREATE TABLE livros (
        id_livro SERIAL PRIMARY KEY,
        id_autor INT NOT NULL REFERENCES autores(id_autor),
        titulo VARCHAR(150) NOT NULL
    );
    ```

### O essencial de manipulação (`DML`)

- **Como desenhar seu DER:** Você pode escrever o diagrama em texto usando **Mermaid** (`flowchart LR`, como no exemplo acima) dentro de um arquivo `.md` no VS Code (visualizando com `Ctrl + Shift + V`) ou montar visualmente em ferramentas gratuitas como **[draw.io](https://app.diagrams.net/)** e **brModelo**.
- **Inserir, alterar e apagar (`INSERT`, `UPDATE` e `DELETE`):** Insira primeiro os registros do lado `(1, 1)` (pai) e depois os do lado `(0, n)` (filho). Todo `UPDATE` e `DELETE` deve vir acompanhado de `WHERE`.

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
| [Mermaid — Flowchart Syntax](https://mermaid.js.org/syntax/flowchart.html) | documentação oficial | en | 7 min | **Essencial:** conferir como montar retângulos `[...]`, losangos `{...}` e rótulos nas linhas no VS Code. |
| [draw.io — Ferramenta Online de Diagramas](https://app.diagrams.net/) | ferramenta web | pt/en | 5 min | **Essencial:** alternativa visual gratuita no navegador para desenhar o DER e exportar em PNG/PDF. |
| [SQLBolt — Lessons 13, 14 e 15: INSERT, UPDATE e DELETE](https://sqlbolt.com/lesson/inserting_rows) | tutorial | en | 10 min | **Essencial:** fazer os exercícios rápidos de inserção (Lesson 13), atualização (Lesson 14) e remoção segura (Lesson 15). |
| [SQLBolt — Lesson 16: Creating tables](https://sqlbolt.com/lesson/creating_tables) | tutorial | en | 8 min | **Essencial:** entender a sintaxe do `CREATE TABLE`, tipos de dados e chaves. |
| [Documentação PostgreSQL — Creating a New Table](https://www.postgresql.org/docs/current/tutorial-table.html) | documentação oficial | en | 15 min | **Aprofundamento opcional:** ler a seção *2.3. Creating a New Table* na documentação oficial. |

### Estou pronto para o desafio?

- [ ] Consigo explicar por que a chave estrangeira (`FK`) sempre fica no lado `(0, n)` do diagrama.
- [ ] Meu container Docker está ativo e conectado no VS Code (verificação acima).
- [ ] Sei onde consultar a documentação oficial quando travar.

---

## 3. Desafio aberto

### Contexto

A cafeteria decidiu controlar também os fornecedores dos seus insumos (como grãos de café e embalagens) dentro do banco `cafeteria_pi`. Antes de criar as tabelas no banco, o time precisa do desenho estrutural desse novo módulo.

### Enunciado

Realize a modelagem e a implementação no banco `cafeteria_pi`:

1. **Modelagem (DER):** Desenhe o diagrama Entidade-Relacionamento das duas novas tabelas (`fornecedores` e `insumos`), destacando `PK`, `FK`, o losango de relacionamento e as cardinalidades `(1, 1)` e `(0, n)` entre elas. Salve o diagrama na pasta `entregaveis/` (como `.png`, `.pdf` ou `.mmd`).
2. **Criação (`DDL`):** Escreva em `entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql` os comandos para criar `fornecedores` (`id_fornecedor` PK, `nome` obrigatório, `cidade`) e `insumos` (`id_insumo` PK, `id_fornecedor` FK, `nome` obrigatório, `custo_unitario`).
3. **Carga (`DML`):** No mesmo script, insira 2 fornecedores e 3 insumos ligados a eles.
4. **Manutenção (`DML`):** Atualize o `custo_unitario` de um dos insumos usando `UPDATE ... WHERE` e apague um insumo de teste usando `DELETE ... WHERE`.

### Requisitos e restrições

- Salve o diagrama DER em `entregas/<seu-nome>/modulo-04/entregaveis/` e o script SQL comentado em `entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql`.
- Todo `UPDATE` e `DELETE` deve obrigatoriamente usar `WHERE`.
- O script deve rodar do início ao fim sem erros no PostgreSQL.
- Tempo sugerido: 35 minutos.

### Pistas

??? tip "Pista 1: por onde começar"

    No diagrama, `fornecedores` fica no lado `(1, 1)` (cada insumo vem de 1 fornecedor) e `insumos` fica no lado `(0, n)` (um fornecedor pode fornecer 0 ou vários insumos), recebendo `id_fornecedor FK`. Na hora de rodar o SQL, crie e popule `fornecedores` antes de `insumos` para a chave estrangeira funcionar.

??? tip "Pista 2: uma ferramenta ou conceito útil"

    Coloque `DROP TABLE IF EXISTS insumos, fornecedores;` no topo do script para poder reexecutar seus testes livremente sem erro de tabela duplicada. Para o diagrama, use o mesmo código `flowchart LR` da seção 2 como base no VS Code ou desenhe no [draw.io](https://app.diagrams.net/) e exporte em PNG.

??? tip "Pista 3: um ponto de atenção"

    Use `SERIAL PRIMARY KEY` nas colunas de ID para não precisar digitar os números de identificação manualmente no `INSERT`. No VS Code, execute o script pelo botão verde de **Play** (`Ctrl + Shift + E`) e clique em **Refresh** na pasta `Tables` do painel lateral do PostgreSQL para visualizar as novas tabelas — ou rode pelo terminal com `docker exec -i pi_junior_sql psql -U pi_trainee -d cafeteria_pi < entregas/<seu-nome>/modulo-04/src/ddl_dml_cafeteria.sql`.

### Critérios de pronto

O desafio está concluído quando:

- [ ] O diagrama DER das tabelas `fornecedores` e `insumos` está salvo em `entregas/<seu-nome>/modulo-04/entregaveis/`.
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

1. O diagrama DER em `entregaveis/diagrama_fornecedores.png` (ou `.pdf` / `.mmd`).
2. O arquivo `src/ddl_dml_cafeteria.sql`, conforme os critérios de pronto.
3. Uma nota em Markdown com o modelo abaixo.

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
│   └── diagrama_fornecedores.png
└── README.md
```

### Modelo da nota

```markdown
# Criando Tabelas e Manipulando Dados (DDL e DML Básico): nota de [Seu Nome]

## Contexto

O que eu precisava resolver, em 2 ou 3 frases.

## O que eu fiz

As decisões principais, na ordem em que aconteceram (incluindo como estruturei o diagrama DER).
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