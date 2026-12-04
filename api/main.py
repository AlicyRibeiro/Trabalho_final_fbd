from fastapi import FastAPI, HTTPException
from database import get_connection
from schemas import AnimalCreate, AnimalUpdate, AdotanteCreate, AdocaoCreate

app = FastAPI(
    title="API - Sistema de Resgate e Adoção de Animais",
    description="Entrega 4 - QXD0011 Fundamentos de Banco de Dados (UFC Quixadá)",
    version="1.0.0"
)

# =========================================================================
# CRUD COMPLETO - ANIMAL
# =========================================================================

@app.get("/animais", tags=["Animais"])
def listar_animais(situacao: str | None = None, limit: int = 50):
    conn = get_connection()
    cur = conn.cursor()
    try:
        if situacao:
            cur.execute(
                "SELECT * FROM animal WHERE situacao_atual ILIKE %s ORDER BY id_animal LIMIT %s;",
                (f"%{situacao}%", limit)
            )
        else:
            cur.execute("SELECT * FROM animal ORDER BY id_animal LIMIT %s;", (limit,))
        return cur.fetchall()
    finally:
        cur.close()
        conn.close()

@app.get("/animais/{id_animal}", tags=["Animais"])
def buscar_animal(id_animal: int):
    conn = get_connection()
    cur = conn.cursor()
    try:
        cur.execute("SELECT * FROM animal WHERE id_animal = %s;", (id_animal,))
        animal = cur.fetchone()
        if not animal:
            raise HTTPException(status_code=404, detail="Animal não encontrado")
        return animal
    finally:
        cur.close()
        conn.close()

@app.post("/animais", status_code=201, tags=["Animais"])
def cadastrar_animal(animal: AnimalCreate):
    conn = get_connection()
    cur = conn.cursor()
    try:
        novo_id = animal.id_animal
        if novo_id is None:
            cur.execute("SELECT COALESCE(MAX(id_animal), 0) + 1 AS proximo_id FROM animal;")
            novo_id = cur.fetchone()["proximo_id"]

        query = """
            INSERT INTO animal (
                id_animal, nome, especie, raca, sexo,
                idade_aproximada, porte, caracteristicas, situacao_atual
            )
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
            RETURNING *;
        """
        cur.execute(query, (
            novo_id, animal.nome, animal.especie, animal.raca, animal.sexo,
            animal.idade_aproximada, animal.porte, animal.caracteristicas,
            animal.situacao_atual
        ))
        criado = cur.fetchone()
        conn.commit()
        return criado
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=f"Erro ao inserir animal: {str(e)}")
    finally:
        cur.close()
        conn.close()

@app.put("/animais/{id_animal}", tags=["Animais"])
def atualizar_animal(id_animal: int, dados: AnimalUpdate):
    conn = get_connection()
    cur = conn.cursor()
    try:
        campos = {k: v for k, v in dados.model_dump().items() if v is not None}
        if not campos:
            raise HTTPException(status_code=400, detail="Nenhum campo enviado para atualização")

        set_clause = ", ".join([f"{chave} = %s" for chave in campos.keys()])
        valores = list(campos.values()) + [id_animal]

        query = f"UPDATE animal SET {set_clause} WHERE id_animal = %s RETURNING *;"
        cur.execute(query, valores)
        atualizado = cur.fetchone()
        if not atualizado:
            raise HTTPException(status_code=404, detail="Animal não encontrado")
        conn.commit()
        return atualizado
    except HTTPException:
        raise
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=f"Erro ao atualizar animal: {str(e)}")
    finally:
        cur.close()
        conn.close()

@app.delete("/animais/{id_animal}", tags=["Animais"])
def remover_animal(id_animal: int):
    conn = get_connection()
    cur = conn.cursor()
    try:
        cur.execute("DELETE FROM animal WHERE id_animal = %s RETURNING id_animal;", (id_animal,))
        removido = cur.fetchone()
        if not removido:
            raise HTTPException(status_code=404, detail="Animal não encontrado")
        conn.commit()
        return {"mensagem": f"Animal {id_animal} removido com sucesso."}
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=f"Erro ao remover: {str(e)}")
    finally:
        cur.close()
        conn.close()

# =========================================================================
# ROTAS ADICIONAIS - ADOTANTES E ADOÇÕES (JOIN)
# =========================================================================

@app.get("/adotantes", tags=["Adotantes"])
def listar_adotantes(limit: int = 50):
    conn = get_connection()
    cur = conn.cursor()
    try:
        cur.execute("SELECT * FROM adotante ORDER BY id_adotante LIMIT %s;", (limit,))
        return cur.fetchall()
    finally:
        cur.close()
        conn.close()

@app.post("/adotantes", status_code=201, tags=["Adotantes"])
def cadastrar_adotante(adotante: AdotanteCreate):
    conn = get_connection()
    cur = conn.cursor()
    try:
        novo_id = adotante.id_adotante
        if novo_id is None:
            cur.execute("SELECT COALESCE(MAX(id_adotante), 0) + 1 AS proximo_id FROM adotante;")
            novo_id = cur.fetchone()["proximo_id"]

        query = """
            INSERT INTO adotante (id_adotante, cpf, nome, rua, numero, bairro, cidade, cep, email)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
            RETURNING *;
        """
        cur.execute(query, (
            novo_id, adotante.cpf, adotante.nome, adotante.rua,
            adotante.numero, adotante.bairro, adotante.cidade,
            adotante.cep, adotante.email
        ))
        criado = cur.fetchone()
        conn.commit()
        return criado
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=f"Erro ao cadastrar adotante: {str(e)}")
    finally:
        cur.close()
        conn.close()

@app.get("/adocoes", tags=["Adoções"])
def listar_adocoes_detalhadas(limit: int = 50):
    conn = get_connection()
    cur = conn.cursor()
    try:
        query = """
            SELECT
                ad.id_adocao,
                ad.data_adocao,
                ad.observacoes,
                an.id_animal,
                an.nome AS nome_animal,
                an.especie,
                adot.id_adotante,
                adot.nome AS nome_adotante,
                adot.cpf AS cpf_adotante
            FROM adocao ad
            JOIN animal an ON ad.id_animal = an.id_animal
            JOIN adotante adot ON ad.id_adotante = adot.id_adotante
            ORDER BY ad.data_adocao DESC
            LIMIT %s;
        """
        cur.execute(query, (limit,))
        return cur.fetchall()
    finally:
        cur.close()
        conn.close()

@app.post("/adocoes", status_code=201, tags=["Adoções"])
def registrar_adocao(adocao: AdocaoCreate):
    conn = get_connection()
    cur = conn.cursor()
    try:
        novo_id = adocao.id_adocao
        if novo_id is None:
            cur.execute("SELECT COALESCE(MAX(id_adocao), 0) + 1 AS proximo_id FROM adocao;")
            novo_id = cur.fetchone()["proximo_id"]

        query = """
            INSERT INTO adocao (id_adocao, data_adocao, observacoes, id_animal, id_adotante)
            VALUES (%s, %s, %s, %s, %s)
            RETURNING *;
        """
        cur.execute(query, (
            novo_id, adocao.data_adocao, adocao.observacoes,
            adocao.id_animal, adocao.id_adotante
        ))
        criada = cur.fetchone()
        cur.execute(
            "UPDATE animal SET situacao_atual = 'Adotado' WHERE id_animal = %s;",
            (adocao.id_animal,)
        )
        conn.commit()
        return criada
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=f"Erro ao registrar adoção: {str(e)}")
    finally:
        cur.close()
        conn.close()