# Trainee SQL: Bancos de Dados Relacionais

Bem-vindo ao trainee de SQL e Bancos de Dados Relacionais da diretoria de Projetos da Pi Júnior. O objetivo não é formar você como um dicionário ambulante de sintaxes e comandos, e sim ajudar você a ser uma pessoa investigativa, autodidata e inovadora, que sabe estruturar dados, responder a perguntas de negócio e integrar ferramentas por conta própria.

## Como cada módulo funciona

Todo módulo tem o mesmo formato, desenhado para você aprender a aprender e não apenas a seguir um manual de instruções cego:

1. **Mapa do conceito:** o que é e por que importa nos projetos da Pi Júnior.
2. **Mínimo para começar:** só o essencial, com referências curadas e comandos base.
3. **Desafio aberto:** enunciado com pistas, sem solução passo a passo.
4. **Pergunta de pesquisa:** um ponto avançado a ser descoberto de forma independente.
5. **Entregável documentado:** uma nota curta de aprendizado, versionada no seu fork e entregue por Pull Request.

## Escada de ajuda

É perfeitamente normal (e esperado) que você trave em erros de sintaxe SQL, restrições de chaves estrangeiras ou na conexão com o container Docker. Ao travar, percorra a escada na ordem e registre suas dúvidas:

1. Documentação oficial da ferramenta (ex: documentação do PostgreSQL, Docker ou ajuda interna do `psql` com `\?`).
2. Busca na web (StackOverflow, fóruns) com a mensagem de erro exata retornada pelo banco.
3. IA como tutor, explicitando o que você já fez, qual erro apareceu e por quê.
4. Colegas de turma.
5. Mentor designado.

## Por onde começar

Antes de iniciar os exercícios, ligue o banco de dados de exemplo pelo terminal (`docker compose up -d` dentro da pasta `ambiente/`).

- **Semana 2:** SQL e Bancos de Dados Relacionais (Módulos 1 a 5 + Desafio Final)



# Trainee SQL: Bancos de Dados Relacionais

Bem-vindo ao trainee de SQL e Bancos de Dados Relacionais da diretoria de Projetos da Pi Júnior. O objetivo não é formar você como um dicionário ambulante de sintaxes e comandos, e sim ajudar você a ser uma pessoa investigativa, autodidata e inovadora, que sabe estruturar dados, responder a perguntas de negócio e integrar ferramentas por conta própria.

## Como cada módulo funciona

Todo módulo tem o mesmo formato, desenhado para você aprender a aprender e não apenas a seguir um manual de instruções cego:

1. **Mapa do conceito:** o que é e por que importa nos projetos da Pi Júnior.
2. **Mínimo para começar:** só o essencial, com referências curadas e comandos base.
3. **Desafio aberto:** enunciado com pistas, sem solução passo a passo.
4. **Pergunta de pesquisa:** um ponto avançado a ser descoberto de forma independente.
5. **Entregável documentado:** uma nota curta de aprendizado, versionada no seu fork e entregue por Pull Request.

## Escada de ajuda

É perfeitamente normal (e esperado) que você trave em erros de sintaxe SQL, restrições de chaves estrangeiras ou na conexão entre o VS Code e o container Docker. Ao travar, percorra a escada na ordem e registre suas dúvidas:

1. Documentação oficial da ferramenta (ex.: documentação do PostgreSQL, Docker, extensão PostgreSQL da Microsoft no VS Code ou ajuda interna do `psql` com `\?`).
2. Busca na web (StackOverflow, fóruns) com a mensagem de erro exata retornada pelo banco.
3. IA como tutor, explicitando o que você já fez, qual erro apareceu e por quê.
4. Colegas de turma.
5. Mentor designado.

## Por onde começar

Todo o desenvolvimento da trilha acontece em duas ferramentas leves: **Docker via terminal** (para subir o banco PostgreSQL 16 isolado) e **VS Code** como IDE única, utilizando a extensão oficial **PostgreSQL** (publicada pela Microsoft) para explorar tabelas e executar suas queries.

Antes de iniciar os exercícios:

1. Abra o seu fork do repositório no **VS Code** (`code .`) e, pelo terminal integrado (`Ctrl + '`), ligue o banco de dados de exemplo:
   ```bash
   cd ambiente
   docker compose up -d
   ```
2. Conecte-se ao banco pela extensão **PostgreSQL** na barra lateral do VS Code (`Server Name: localhost`, `Port: 5432`, `Database Name: cafeteria_pi`, `User Name: pi_trainee`, `Password: pi_password`).
3. Ao encerrar seus estudos do dia, pause o container para liberar memória RAM rodando `docker compose stop` dentro da pasta `ambiente/`.

- **Semana 2:** SQL e Bancos de Dados Relacionais (Módulos 1 a 5 + Desafio Final)




