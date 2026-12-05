"""Fábrica de rotas CRUD genéricas (SQL puro com psycopg2, sem ORM)."""
from typing import Callable, Optional

from fastapi import APIRouter, HTTPException, Request, Response
from pydantic import BaseModel

from .database import get_cursor
from .schemas import Telefone, make_update_model


def make_crud_router(
    *,
    prefix: str,
    tag: str,
    table: str,
    pk: str,
    create_model: type[BaseModel],
    before_create: Optional[Callable] = None,  # (cur, dados) -> None
    after_create: Optional[Callable] = None,   # (cur, dados, linha) -> None
    after_delete: Optional[Callable] = None,   # (cur, linha) -> None
)    -> APIRouter:
    router = APIRouter(prefix=prefix, tags=[tag])
    update_model = make_update_model(create_model)
    cols = list(create_model.model_fields.keys())  # whitelist: nomes de colunas vêm daqui, nunca do usuário

    # ---------- READ (lista, com filtros por coluna: ?especie=Canino&porte=Médio) ----------
    @router.get("", summary=f"Listar {tag}")
    def listar(request: Request, limit: int = 50, offset: int = 0):
        filtros = {k: v for k, v in request.query_params.items() if k in cols}
        where = " AND ".join(f"{c} = %s" for c in filtros)
        sql = f"SELECT * FROM {table}"
        if where:
            sql += f" WHERE {where}"
        sql += f" ORDER BY {pk} LIMIT %s OFFSET %s"
        with get_cursor() as cur:
            cur.execute(sql, [*filtros.values(), limit, offset])
            return cur.fetchall()

    # ---------- READ (um registro) ----------
    @router.get("/{item_id}", summary=f"Buscar {tag} por id")
    def buscar(item_id: int):
        with get_cursor() as cur:
            cur.execute(f"SELECT * FROM {table} WHERE {pk} = %s", (item_id,))
            linha = cur.fetchone()
        if not linha:
            raise HTTPException(404, f"{tag} {item_id} não encontrado")
        return linha

    # ---------- CREATE ----------
    @router.post("", status_code=201, summary=f"Criar {tag}")
    def criar(dados: create_model):
        d = dados.model_dump()
        with get_cursor() as cur:
            if before_create:
                before_create(cur, d)
            # As colunas id_* da Entrega 3 são INT simples (sem SERIAL), então geramos o próximo id.
            cur.execute(f"LOCK TABLE {table} IN EXCLUSIVE MODE")
            cur.execute(f"SELECT COALESCE(MAX({pk}), 0) + 1 AS prox FROM {table}")
            novo_id = cur.fetchone()["prox"]
            colunas = ", ".join([pk, *cols])
            marcadores = ", ".join(["%s"] * (len(cols) + 1))
            cur.execute(
                f"INSERT INTO {table} ({colunas}) VALUES ({marcadores}) RETURNING *",
                [novo_id, *d.values()],
            )
            linha = cur.fetchone()
            if after_create:
                after_create(cur, d, linha)
        return linha

    # ---------- UPDATE (parcial: só atualiza o que for enviado) ----------
    @router.put("/{item_id}", summary=f"Atualizar {tag}")
    def atualizar(item_id: int, dados: update_model):
        d = dados.model_dump(exclude_unset=True)
        if not d:
            raise HTTPException(400, "Envie ao menos um campo para atualizar")
        sets = ", ".join(f"{c} = %s" for c in d)
        with get_cursor() as cur:
            cur.execute(
                f"UPDATE {table} SET {sets} WHERE {pk} = %s RETURNING *",
                [*d.values(), item_id],
            )
            linha = cur.fetchone()
        if not linha:
            raise HTTPException(404, f"{tag} {item_id} não encontrado")
        return linha

    # ---------- DELETE ----------
    @router.delete("/{item_id}", status_code=204, summary=f"Remover {tag}")
    def remover(item_id: int):
        with get_cursor() as cur:
            cur.execute(f"DELETE FROM {table} WHERE {pk} = %s RETURNING *", (item_id,))
            linha = cur.fetchone()
            if not linha:
                raise HTTPException(404, f"{tag} {item_id} não encontrado")
            if after_delete:
                after_delete(cur, linha)
        return Response(status_code=204)

    return router


def make_phone_router(*, prefix: str, tag: str, table: str, fk: str, parent_table: str) -> APIRouter:
    """Rotas para as tabelas multivaloradas Telefone_* (PK composta: id + numero)."""
    router = APIRouter(prefix=prefix, tags=[tag])

    @router.get("/{item_id}/telefones")
    def listar_telefones(item_id: int):
        with get_cursor() as cur:
            cur.execute(f"SELECT numero FROM {table} WHERE {fk} = %s ORDER BY numero", (item_id,))
            return cur.fetchall()

    @router.post("/{item_id}/telefones", status_code=201)
    def adicionar_telefone(item_id: int, dados: Telefone):
        with get_cursor() as cur:
            cur.execute(f"SELECT 1 FROM {parent_table} WHERE {fk} = %s", (item_id,))
            if not cur.fetchone():
                raise HTTPException(404, "Registro principal não encontrado")
            cur.execute(
                f"INSERT INTO {table} ({fk}, numero) VALUES (%s, %s) RETURNING *",
                (item_id, dados.numero),
            )
            return cur.fetchone()

    @router.delete("/{item_id}/telefones/{numero}", status_code=204)
    def remover_telefone(item_id: int, numero: str):
        with get_cursor() as cur:
            cur.execute(f"DELETE FROM {table} WHERE {fk} = %s AND numero = %s RETURNING numero", (item_id, numero))
            if not cur.fetchone():
                raise HTTPException(404, "Telefone não encontrado")
        return Response(status_code=204)

    return router
