"""API - Sistema de Adoção e Acompanhamento de Animais Resgatados (QXD0011)."""
from contextlib import asynccontextmanager

from fastapi import FastAPI, HTTPException
from fastapi.responses import JSONResponse
from psycopg2 import errors, IntegrityError

from . import schemas
from .crud import make_crud_router, make_phone_router
from .database import close_pool, get_cursor, init_pool

from typing import Optional

@asynccontextmanager
async def lifespan(app: FastAPI):
    init_pool()
    yield
    close_pool()


app = FastAPI(
    title="Sistema de Adoção de Animais Resgatados",
    description="API CRUD sobre o banco PostgreSQL da Entrega 3 (QXD0011 - UFC Quixadá).",
    version="1.0.0",
    lifespan=lifespan,
)


# ----------------------------------------------------------------------------
# Tratamento de erros de integridade do banco -> respostas HTTP claras
# ----------------------------------------------------------------------------
@app.exception_handler(IntegrityError)
async def integrity_handler(request, exc: IntegrityError):
    if isinstance(exc, errors.UniqueViolation):
        msg = "Registro duplicado (valor único já existe, ex.: CPF, CRMV ou devolução da mesma adoção)."
    elif isinstance(exc, errors.ForeignKeyViolation):
        msg = "Violação de chave estrangeira: o registro referenciado não existe ou ainda é usado por outros registros."
    elif isinstance(exc, errors.NotNullViolation):
        msg = "Campo obrigatório ausente."
    else:
        msg = "Violação de integridade dos dados."
    return JSONResponse(status_code=409, content={"detail": msg, "db": exc.diag.message_primary})


# ----------------------------------------------------------------------------
# Regras de negócio (hooks) - mantêm Animal.situacao_atual consistente
# ----------------------------------------------------------------------------
def adocao_antes(cur, d):
    cur.execute("SELECT situacao_atual FROM animal WHERE id_animal = %s", (d["id_animal"],))
    animal = cur.fetchone()
    if not animal:
        raise HTTPException(404, "Animal não encontrado")
    if animal["situacao_atual"] == "Adotado":
        raise HTTPException(409, "Animal já está adotado. Registre a devolução antes de uma nova adoção.")


def adocao_depois(cur, d, linha):
    cur.execute("UPDATE animal SET situacao_atual = 'Adotado' WHERE id_animal = %s", (d["id_animal"],))
    # encerra a permanência em abrigo, se houver uma em aberto
    cur.execute(
        "UPDATE permanencia_abrigo SET data_saida = %s WHERE id_animal = %s AND data_saida IS NULL",
        (d["data_adocao"], d["id_animal"]),
    )


def devolucao_depois(cur, d, linha):
    cur.execute(
        "UPDATE animal SET situacao_atual = 'Devolvido' "
        "WHERE id_animal = (SELECT id_animal FROM adocao WHERE id_adocao = %s)",
        (d["id_adocao"],),
    )

def permanencia_antes(cur, d):
    if d["data_saida"] is None:
        # 1. Impede que o mesmo animal tenha duas permanências em aberto simultaneamente
        cur.execute(
            "SELECT 1 FROM permanencia_abrigo WHERE id_animal = %s AND data_saida IS NULL",
            (d["id_animal"],),
        )
        if cur.fetchone():
            raise HTTPException(409, "Animal já possui uma permanência em abrigo em aberto.")

        # 2. Verifica a capacidade máxima do abrigo
        cur.execute("SELECT nome, capacidade FROM abrigo WHERE id_abrigo = %s", (d["id_abrigo"],))
        abrigo = cur.fetchone()
        if not abrigo:
            raise HTTPException(404, "Abrigo não encontrado")

        if abrigo["capacidade"] is not None:
            cur.execute(
                "SELECT COUNT(*) AS ocupados FROM permanencia_abrigo WHERE id_abrigo = %s AND data_saida IS NULL",
                (d["id_abrigo"],),
            )
            ocupados = cur.fetchone()["ocupados"]
            if ocupados >= abrigo["capacidade"]:
                raise HTTPException(
                    409,
                    f"Capacidade máxima do abrigo '{abrigo['nome']}' atingida ({ocupados}/{abrigo['capacidade']}).",
                )
            
def permanencia_depois(cur, d, linha):
    if d["data_saida"] is None:
        cur.execute("UPDATE animal SET situacao_atual = 'Em Abrigo' WHERE id_animal = %s", (d["id_animal"],))

def adocao_apos_excluir(cur, linha):
    cur.execute("UPDATE animal SET situacao_atual = 'Disponível' WHERE id_animal = %s", (linha["id_animal"],))


def devolucao_apos_excluir(cur, linha):
    cur.execute(
        "UPDATE animal SET situacao_atual = 'Adotado' "
        "WHERE id_animal = (SELECT id_animal FROM adocao WHERE id_adocao = %s)",
        (linha["id_adocao"],),
    )


# ----------------------------------------------------------------------------
# Rotas CRUD
# ----------------------------------------------------------------------------
CONFIG = [
    dict(prefix="/animais", tag="Animal", table="animal", pk="id_animal", create_model=schemas.Animal),
    dict(prefix="/responsaveis", tag="Responsável", table="responsavel", pk="id_responsavel", create_model=schemas.Responsavel),
    dict(prefix="/abrigos", tag="Abrigo", table="abrigo", pk="id_abrigo", create_model=schemas.Abrigo),
    dict(prefix="/veterinarios", tag="Veterinário", table="veterinario", pk="id_veterinario", create_model=schemas.Veterinario),
    dict(prefix="/adotantes", tag="Adotante", table="adotante", pk="id_adotante", create_model=schemas.Adotante),
    dict(prefix="/resgates", tag="Resgate", table="resgate", pk="id_resgate", create_model=schemas.Resgate),
    dict(prefix="/permanencias", tag="Permanência em Abrigo", table="permanencia_abrigo", pk="id_permanencia",
         create_model=schemas.PermanenciaAbrigo, before_create=permanencia_antes, after_create=permanencia_depois),
    dict(prefix="/atendimentos", tag="Atendimento Veterinário", table="atendimento_veterinario", pk="id_atendimento",
         create_model=schemas.AtendimentoVeterinario),
    dict(prefix="/adocoes", tag="Adoção", table="adocao", pk="id_adocao", create_model=schemas.Adocao,
         before_create=adocao_antes, after_create=adocao_depois, after_delete=adocao_apos_excluir),
    dict(prefix="/devolucoes", tag="Devolução", table="devolucao", pk="id_devolucao", create_model=schemas.Devolucao,
         after_create=devolucao_depois, after_delete=devolucao_apos_excluir),
]
for cfg in CONFIG:
    app.include_router(make_crud_router(**cfg))

for prefix, table, fk, parent in [
    ("/responsaveis", "telefone_responsavel", "id_responsavel", "responsavel"),
    ("/abrigos", "telefone_abrigo", "id_abrigo", "abrigo"),
    ("/veterinarios", "telefone_veterinario", "id_veterinario", "veterinario"),
    ("/adotantes", "telefone_adotante", "id_adotante", "adotante"),
]:
    app.include_router(make_phone_router(prefix=prefix, tag="Telefones", table=table, fk=fk, parent_table=parent))


# ----------------------------------------------------------------------------
# Consultas especiais (RF03, RF11, RF12 e consultas da Entrega 3)
# ----------------------------------------------------------------------------
@app.get("/animais/{id_animal}/historico", tags=["Consultas"], summary="Histórico completo do animal (RF03)")
def historico_animal(id_animal: int):
    sql = """
        SELECT 'Resgate' AS evento, data_resgate AS data, COALESCE(situacao_encontrada, '') AS detalhe
          FROM resgate WHERE id_animal = %(id)s
        UNION ALL
        SELECT 'Entrada em abrigo', p.data_entrada, a.nome
          FROM permanencia_abrigo p JOIN abrigo a ON a.id_abrigo = p.id_abrigo WHERE p.id_animal = %(id)s
        UNION ALL
        SELECT 'Saída de abrigo', p.data_saida, a.nome
          FROM permanencia_abrigo p JOIN abrigo a ON a.id_abrigo = p.id_abrigo
         WHERE p.id_animal = %(id)s AND p.data_saida IS NOT NULL
        UNION ALL
        SELECT 'Atendimento veterinário', data_atendimento, procedimento
          FROM atendimento_veterinario WHERE id_animal = %(id)s
        UNION ALL
        SELECT 'Adoção', ad.data_adocao, t.nome
          FROM adocao ad JOIN adotante t ON t.id_adotante = ad.id_adotante WHERE ad.id_animal = %(id)s
        UNION ALL
        SELECT 'Devolução', d.data_devolucao, d.motivo
          FROM devolucao d JOIN adocao ad ON ad.id_adocao = d.id_adocao WHERE ad.id_animal = %(id)s
        ORDER BY data
    """
    with get_cursor() as cur:
        cur.execute("SELECT * FROM animal WHERE id_animal = %s", (id_animal,))
        animal = cur.fetchone()
        if not animal:
            raise HTTPException(404, "Animal não encontrado")
        cur.execute(sql, {"id": id_animal})
        return {"animal": animal, "historico": cur.fetchall()}


@app.get("/consultas/animais-disponiveis", tags=["Consultas"], summary="Animais disponíveis para adoção")
def animais_disponiveis():
    with get_cursor() as cur:
        cur.execute("SELECT nome, especie, raca, porte FROM animal WHERE situacao_atual = 'Disponível' ORDER BY nome")
        return cur.fetchall()


@app.get("/consultas/resgates-detalhados", tags=["Consultas"], summary="Resgates com animal e responsável")
def resgates_detalhados():
    with get_cursor() as cur:
        cur.execute("""
            SELECT r.data_resgate, r.situacao_encontrada, a.nome AS nome_animal, p.nome AS nome_responsavel
              FROM resgate r
              JOIN animal a ON a.id_animal = r.id_animal
              JOIN responsavel p ON p.id_responsavel = r.id_responsavel
             ORDER BY r.data_resgate
        """)
        return cur.fetchall()


@app.get("/consultas/animais-em-abrigo", tags=["Consultas"], summary="Animais atualmente em abrigo")
def animais_em_abrigo():
    with get_cursor() as cur:
        cur.execute("""
            SELECT an.nome AS nome_animal, ab.nome AS nome_abrigo, pa.data_entrada
              FROM permanencia_abrigo pa
              JOIN animal an ON an.id_animal = pa.id_animal
              JOIN abrigo ab ON ab.id_abrigo = pa.id_abrigo
             WHERE pa.data_saida IS NULL
             ORDER BY ab.nome, an.nome
        """)
        return cur.fetchall()


@app.get("/consultas/estatisticas", tags=["Consultas"], summary="Resumo quantitativo e agrupamento por espécie/porte")
def estatisticas_gerais():
    with get_cursor() as cur:
        cur.execute("""
            SELECT
                COUNT(*) AS total_animais,
                COUNT(*) FILTER (WHERE situacao_atual = 'Disponível') AS disponiveis,
                COUNT(*) FILTER (WHERE situacao_atual = 'Em Abrigo') AS em_abrigo,
                COUNT(*) FILTER (WHERE situacao_atual = 'Em Tratamento') AS em_tratamento,
                COUNT(*) FILTER (WHERE situacao_atual = 'Adotado') AS adotados,
                COUNT(*) FILTER (WHERE situacao_atual = 'Devolvido') AS devolvidos
              FROM animal
        """)
        resumo = cur.fetchone()

        cur.execute("""
            SELECT
                especie,
                COALESCE(porte, 'Não informado') AS porte,
                COUNT(*) AS quantidade,
                COUNT(*) FILTER (WHERE situacao_atual = 'Disponível') AS disponiveis
              FROM animal
             GROUP BY especie, porte
             ORDER BY especie, quantidade DESC
        """)
        por_especie_porte = cur.fetchall()

        return {
            "resumo_geral": resumo,
            "distribuicao_especie_porte": por_especie_porte,
        }
    
@app.get("/consultas/ocupacao-abrigos", tags=["Consultas"], summary="Taxa de ocupação atual de cada abrigo")
def ocupacao_abrigos():
    with get_cursor() as cur:
        cur.execute("""
            SELECT
                ab.id_abrigo,
                ab.nome AS nome_abrigo,
                ab.cidade,
                ab.capacidade,
                COUNT(pa.id_permanencia) AS animais_atuais,
                CASE
                    WHEN ab.capacidade IS NULL OR ab.capacidade = 0 THEN NULL
                    ELSE ROUND((COUNT(pa.id_permanencia)::numeric / ab.capacidade) * 100, 1)
                END AS percentual_ocupacao
              FROM abrigo ab
              LEFT JOIN permanencia_abrigo pa
                ON pa.id_abrigo = ab.id_abrigo AND pa.data_saida IS NULL
             GROUP BY ab.id_abrigo, ab.nome, ab.cidade, ab.capacidade
             ORDER BY percentual_ocupacao DESC NULLS LAST, ab.nome
        """)
        return cur.fetchall()

@app.get("/consultas/recomendar-animais", tags=["Consultas"], summary="Busca inteligente de animais disponíveis (Match)")
def recomendar_animais(
    especie: Optional[str] = None,
    porte: Optional[str] = None,
    sexo: Optional[str] = None,
    idade_max: Optional[int] = None,
    busca: Optional[str] = None,
):
    termo_like = f"%{busca}%" if busca else None
    with get_cursor() as cur:
        cur.execute("""
            SELECT id_animal, nome, especie, raca, sexo, idade_aproximada, porte, caracteristicas
              FROM animal
             WHERE situacao_atual = 'Disponível'
               AND (%s IS NULL OR especie ILIKE %s)
               AND (%s IS NULL OR porte = %s)
               AND (%s IS NULL OR sexo = %s)
               AND (%s IS NULL OR COALESCE(idade_aproximada, 0) <= %s)
               AND (
                   %s IS NULL
                   OR nome ILIKE %s
                   OR COALESCE(raca, '') ILIKE %s
                   OR COALESCE(caracteristicas, '') ILIKE %s
               )
             ORDER BY nome
        """, (
            especie, especie,
            porte, porte,
            sexo, sexo,
            idade_max, idade_max,
            termo_like, termo_like, termo_like, termo_like,
        ))
        return cur.fetchall()
    
@app.get("/health", tags=["Raiz"], summary="Verifica status da API e conexão com o PostgreSQL")
def health_check():
    with get_cursor() as cur:
        cur.execute("SELECT 1 AS ok")
        cur.fetchone()
    return {"status": "ok", "database": "connected"}

@app.get("/", tags=["Raiz"])
def raiz():
    return {"mensagem": "API de Adoção de Animais Resgatados no ar. Documentação em /docs"}

