# Entrega 4 – API de Adoção e Acompanhamento de Animais Resgatados

API em **FastAPI** + **PostgreSQL** (psycopg2, SQL puro) sobre o banco da Entrega 3.

## Como rodar
```bash
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env            # edite com os dados do seu PostgreSQL
uvicorn app.main:app --reload
```
Abra http://127.0.0.1:8000/docs (Swagger) para testar todas as rotas.

## Rotas CRUD (GET lista, GET /{id}, POST, PUT /{id}, DELETE /{id})
/animais, /responsaveis, /abrigos, /veterinarios, /adotantes,
/resgates, /permanencias, /atendimentos, /adocoes, /devolucoes

Telefones: GET/POST /{responsaveis|abrigos|veterinarios|adotantes}/{id}/telefones e DELETE .../telefones/{numero}

Filtros na listagem: `GET /animais?especie=Canino&porte=Médio&situacao_atual=Disponível&limit=20`

## Consultas especiais
- GET /animais/{id}/historico
- GET /consultas/animais-disponiveis
- GET /consultas/animais-em-abrigo
- GET /consultas/resgates-detalhados

## Regras de negócio
- Adoção: bloqueia se o animal já está "Adotado"; marca o animal como "Adotado" e fecha a permanência aberta.
- Devolução: marca o animal como "Devolvido" (UNIQUE em id_adocao garante 1:1).
- Permanência sem data_saida: marca o animal como "Em Abrigo".
- Erros de PK/FK/UNIQUE/NOT NULL viram resposta HTTP 409 com mensagem clara.
