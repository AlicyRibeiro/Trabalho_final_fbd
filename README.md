
# Sistema de Adoção e Acompanhamento de Animais 🐾

Projeto final desenvolvido para a disciplina de **Fundamentos de Banco de Dados (QXD0011)** do curso de Engenharia de Computação da Universidade Federal do Ceará (UFC) – Campus Quixadá.

##  Sobre o Projeto

Sistema relacional modelado e implementado para auxiliar organizações e abrigos na gestão de animais resgatados no estado do Ceará. A aplicação garante a rastreabilidade completa do histórico do animal desde o resgate, passagem por abrigos temporários e atendimentos veterinários até o processo de adoção e eventuais devoluções, expondo operações de gerenciamento por meio de uma API REST conectada ao PostgreSQL.


## Tecnologias Utilizadas

- **SGBD:** PostgreSQL (Modelagem Relacional, DDL, DML e DQL)
- **Back-end / API REST:** Python 3, FastAPI, Uvicorn, Pydantic e `psycopg2-binary`
- **Geração de Dados:** Python com biblioteca `Faker` (massa de dados simulada e coerente com a região do Ceará)
- **Ferramentas:** pgAdmin 4, psql (CLI), Swagger UI, Git/GitHub


##  Estrutura do Repositório
* `/api`: Aplicação REST desenvolvida em FastAPI:
  - `app/main.py`: Inicialização da aplicação, tratamento de exceções de integridade (`HTTP 409`), regras de negócio e consultas especiais.
  - `app/crud.py`: Fábrica de rotas CRUD genéricas e rotas para atributos multivalorados (`Telefone_*`).
  - `app/database.py`: Gerenciamento de pool de conexões (`SimpleConnectionPool`) e transações com commit/rollback automático.
  - `app/schemas.py`: Modelos Pydantic para validação de entrada e atualização parcial.
  - `rodar_api.sh`: Script de inicialização automatizada do ambiente virtual e servidor.
* `/sql`: Contém os scripts SQL sequenciais para criação do esquema (DDL), popularização de dados (DML - 130 registros por tabela) e consultas avançadas (DQL - JOINs e Subconsultas).
* `/scripts`: Contém o script Python utilizado para automação e popularização massiva do banco.
* `/printscreen_app`:  Pasta com imagens do sistema funcionando.


#  Como Executar a API Localmente

1. **Pré-requisitos:** Certifique-se de que o PostgreSQL está ativo e que os scripts da pasta `/sql` já foram executados para criar e popular o banco de dados.

2. **Configurar variáveis de ambiente:**
   Na pasta `/api`, crie um arquivo `.env` com as credenciais do seu banco local:

   ```env
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=projeto_final
   DB_USER=seu_usuario
   DB_PASSWORD=sua_senha
   ```

3. **Iniciar o servidor (Linux/macOS):**
   Utilize o script automatizado que cria o ambiente virtual (venv), instala as dependências e sobe o servidor:

   ```bash
   cd api
   chmod +x rodar_api.sh
   ./rodar_api.sh
   ```

   *(Alternativa manual: `python3 -m venv venv && source venv/bin/activate && pip install -r requirements.txt && uvicorn main:app --reload`).*

4. **Acessar a documentação interativa (Swagger UI):**
   Com o servidor em execução, abra no navegador:

   ```
   http://127.0.0.1:8000/docs

   ```

# Endpoints da API

## Rotas CRUD Completas (GET lista, GET /{id}, POST, PUT /{id}, DELETE /{id})

- `/animais` (suporta filtros por coluna, ex.: `?especie=Canino&porte=Médio&situacao_atual=Disponível&limit=20`)
- `/responsaveis`, `/abrigos`, `/veterinarios`, `/adotantes`
- `/resgates`, `/permanencias`, `/atendimentos`, `/adocoes`, `/devolucoes`

## Telefones (Atributos Multivalorados)

- GET e POST em `/{responsaveis|abrigos|veterinarios|adotantes}/{id}/telefones`
- DELETE em `/{responsaveis|abrigos|veterinarios|adotantes}/{id}/telefones/{numero}`

## Consultas Especiais

- `GET /animais/{id}/historico` — Linha do tempo completa do animal (UNION ALL entre resgate, abrigo, atendimento, adoção e devolução)
- `GET /consultas/animais-disponiveis` — Lista animais com status Disponível
- `GET /consultas/animais-em-abrigo` — Lista animais com permanência ativa (`data_saida IS NULL`)
- `GET /consultas/resgates-detalhados` — Relatório de resgates com nome do animal e do responsável

##  Regras de Negócio Implementadas

- **Adoção (`POST /adocoes`):** Bloqueia com HTTP 409 caso o animal já esteja Adotado; ao registrar, atualiza `situacao_atual` para Adotado e encerra automaticamente a permanência aberta no abrigo.
- **Devolução (`POST /devolucoes`):** Atualiza `situacao_atual` do animal para Devolvido (restrição UNIQUE em `id_adocao` garante relação 1:1).
- **Permanência em Abrigo (`POST /permanencias`):** Quando `data_saida` não é informada, marca o animal como Em Abrigo.
- **Integridade Referencial:** Violações de UNIQUE, FOREIGN KEY e NOT NULL no PostgreSQL são interceptadas e retornadas como HTTP 409 Conflict com mensagem descritiva.

##  Restauração do Banco de Dados (`dump_projeto_final.sql`)

Para configurar ou atualizar a base de dados local no PostgreSQL com a estrutura completa das 14 tabelas e a massa de dados equilibrada do sistema, siga uma das opções abaixo:

### Opção 1: Via Terminal (`psql`)

1. Certifique-se de que o banco de dados `projeto_final` já foi criado no PostgreSQL (ou crie-o com `createdb -U postgres projeto_final`).

2. Na raiz do repositório, execute o comando de restauração:

   ```bash
   psql -U postgres -h localhost -d projeto_final -f banco_dados/dump_projeto_final.sql
   ```

   *(Substitua `postgres` pelo seu usuário local do PostgreSQL, caso utilize outro).*

### Opção 2: Via pgAdmin 4

1. Abra o pgAdmin 4, conecte-se ao servidor local e selecione (ou crie) o banco de dados `projeto_final`.

2. Clique com o botão direito sobre o banco `projeto_final` e selecione **Query Tool**.

3. Clique no ícone de pasta (**Open File**), navegue até `banco_dados/dump_projeto_final.sql` e abra o arquivo.

4. Clique no botão **Execute / Refresh** (`F5`) para recriar as tabelas e popular os registros.


##  Equipe

* Ana Alicy 
* Andressa Pereira 
* Kaylane Castro 
* Rafaela Gomes 
* Riquellne Ferreira 
