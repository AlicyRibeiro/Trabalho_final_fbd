import json
import urllib.error
import urllib.parse
import urllib.request

BASE_URL = "http://127.0.0.1:8000"


def req(metodo: str, caminho: str, dados: dict | None = None):
    url = f"{BASE_URL}{caminho}"
    body = json.dumps(dados).encode("utf-8") if dados is not None else None
    headers = {"Content-Type": "application/json"} if body is not None else {}
    requisicao = urllib.request.Request(url, data=body, headers=headers, method=metodo)
    try:
        with urllib.request.urlopen(requisicao, timeout=10) as resp:
            conteudo = resp.read().decode("utf-8")
            return resp.status, json.loads(conteudo) if conteudo else None
    except urllib.error.HTTPError as e:
        conteudo = e.read().decode("utf-8")
        return e.code, json.loads(conteudo) if conteudo else None


def rodar_testes():
    total_ok = 0

    def ok(msg: str):
        nonlocal total_ok
        total_ok += 1
        print(f"[OK {total_ok:02d}] {msg}")

    print("=== 1. TESTANDO RAIZ E LISTAGENS ===")
    status, data = req("GET", "/")
    assert status == 200, f"Falha na raiz: {data}"
    ok(f"GET / -> {data['mensagem']}")

    status, animais = req("GET", "/animais?limit=5")
    assert status == 200
    ok(f"GET /animais -> {len(animais)} registros retornados")

    print("\n=== 2. TESTANDO CRUD COMPLETO EM /animais ===")
    novo_animal = {
        "nome": "Rex Teste Automatizado",
        "especie": "Canino",
        "raca": "SRD",
        "sexo": "M",
        "idade_aproximada": 3,
        "porte": "Médio",
        "caracteristicas": "Dócil e brincalhão, criado pelo testar_api.py",
        "situacao_atual": "Disponível",
    }
    status, criado = req("POST", "/animais", novo_animal)
    assert status == 201, f"Erro no POST /animais: {criado}"
    id_animal = criado["id_animal"]
    ok(f"POST /animais -> Criado com id_animal={id_animal}")

    status, buscado = req("GET", f"/animais/{id_animal}")
    assert status == 200 and buscado["nome"] == "Rex Teste Automatizado"
    ok(f"GET /animais/{id_animal} -> Encontrado com sucesso")

    status, atualizado = req("PUT", f"/animais/{id_animal}", {"porte": "Grande"})
    assert status == 200 and atualizado["porte"] == "Grande"
    ok(f"PUT /animais/{id_animal} -> Porte atualizado para Grande")

    print("\n=== 3. TESTANDO ADOTANTE E TELEFONES (ATRIBUTO MULTIVALORADO) ===")
    novo_adotante = {
        "cpf": "999.888.777-66",
        "nome": "Adotante Teste Script",
        "rua": "Rua das Flores",
        "numero": 100,
        "bairro": "Centro",
        "cidade": "Quixadá",
        "cep": "63900-000",
        "email": "teste.script@ufc.br",
    }
    status, adotante_criado = req("POST", "/adotantes", novo_adotante)
    assert status == 201, f"Erro no POST /adotantes: {adotante_criado}"
    id_adotante = adotante_criado["id_adotante"]
    ok(f"POST /adotantes -> Criado com id_adotante={id_adotante}")

    tel_1 = "(88) 99999-0001"
    tel_2 = "(88) 98888-0002"
    st1, _ = req("POST", f"/adotantes/{id_adotante}/telefones", {"numero": tel_1})
    st2, _ = req("POST", f"/adotantes/{id_adotante}/telefones", {"numero": tel_2})
    assert st1 == 201 and st2 == 201, "Erro ao cadastrar telefones multivalorados"

    _, lista_tels = req("GET", f"/adotantes/{id_adotante}/telefones")
    assert len(lista_tels) == 2
    ok(f"POST & GET /adotantes/{id_adotante}/telefones -> {len(lista_tels)} telefones vinculados")

    tel_1_enc = urllib.parse.quote(tel_1, safe="")
    st_del_tel, _ = req("DELETE", f"/adotantes/{id_adotante}/telefones/{tel_1_enc}")
    assert st_del_tel == 204
    ok(f"DELETE /adotantes/{id_adotante}/telefones/{tel_1} -> HTTP 204")

    print("\n=== 4. TESTANDO REGRAS DE NEGÓCIO: ADOÇÃO E DEVOLUÇÃO ===")
    adocao_payload = {
        "data_adocao": "2026-12-04",
        "observacoes": "Adoção via script de teste",
        "id_animal": id_animal,
        "id_adotante": id_adotante,
    }
    status, adocao_criada = req("POST", "/adocoes", adocao_payload)
    assert status == 201, f"Erro ao registrar adoção: {adocao_criada}"
    id_adocao = adocao_criada["id_adocao"]
    ok(f"POST /adocoes -> Adoção {id_adocao} registrada")

    _, animal_status = req("GET", f"/animais/{id_animal}")
    assert animal_status["situacao_atual"] == "Adotado"
    ok("Regra de negócio (Adoção) -> Animal marcado como 'Adotado'")

    status_dup, _ = req("POST", "/adocoes", adocao_payload)
    assert status_dup == 409, f"Esperava 409 na adoção duplicada, veio {status_dup}"
    ok("Bloqueio de adoção duplicada -> Retornou HTTP 409")

    devolucao_payload = {
        "data_devolucao": "2026-12-05",
        "motivo": "Inadaptação ao espaço do apartamento (teste automatizado)",
        "situacao_pos_retorno": "Saudável",
        "id_adocao": id_adocao,
    }
    status, dev_criada = req("POST", "/devolucoes", devolucao_payload)
    assert status == 201, f"Erro ao registrar devolução: {dev_criada}"
    id_devolucao = dev_criada["id_devolucao"]
    ok(f"POST /devolucoes -> Devolução {id_devolucao} registrada")

    _, animal_devolvido = req("GET", f"/animais/{id_animal}")
    assert animal_devolvido["situacao_atual"] == "Devolvido"
    ok("Regra de negócio (Devolução) -> Animal marcado como 'Devolvido'")

    status_dev_dup, _ = req("POST", "/devolucoes", devolucao_payload)
    assert status_dev_dup == 409, f"Esperava 409 na devolução duplicada (1:1), veio {status_dev_dup}"
    ok("Restrição UNIQUE (1:1) em devolução -> Retornou HTTP 409")

    print("\n=== 4.1. TESTANDO LOTAÇÃO DE ABRIGO (CAPACIDADE = 1) ===")
    st_ab, abrigo_tmp = req("POST", "/abrigos", {"nome": "Abrigo Teste Lotação", "cidade": "Quixadá", "capacidade": 1})
    assert st_ab == 201
    id_abrigo_tmp = abrigo_tmp["id_abrigo"]

    st_p1, perm1 = req("POST", "/permanencias", {"data_entrada": "2026-12-05", "id_animal": id_animal, "id_abrigo": id_abrigo_tmp})
    assert st_p1 == 201
    assert req("GET", f"/animais/{id_animal}")[1]["situacao_atual"] == "Em Abrigo"
    ok("POST /permanencias -> Entrada registrada e status atualizado para 'Em Abrigo'")

    id_animal_2 = req("POST", "/animais", {**novo_animal, "nome": "Bolinha Lotação"})[1]["id_animal"]
    st_p2, resp_lotado = req("POST", "/permanencias", {"data_entrada": "2026-12-05", "id_animal": id_animal_2, "id_abrigo": id_abrigo_tmp})
    assert st_p2 == 409, f"Esperava 409 por lotação, veio {st_p2}"
    ok(f"Bloqueio de superlotação do abrigo -> HTTP 409 ({resp_lotado['detail']})")

    assert req("DELETE", f"/permanencias/{perm1['id_permanencia']}")[0] == 204
    assert req("DELETE", f"/animais/{id_animal_2}")[0] == 204
    assert req("DELETE", f"/abrigos/{id_abrigo_tmp}")[0] == 204

    print("\n=== 5. TESTANDO CONSULTAS ESPECIAIS E ANALÍTICAS ===")
    query_match = urllib.parse.urlencode({"especie": "Canino", "porte": "Grande", "busca": "dócil"})
    rotas_consulta = [
        "/health",
        f"/animais/{id_animal}/historico",
        "/consultas/animais-disponiveis",
        "/consultas/animais-em-abrigo",
        "/consultas/resgates-detalhados",
        "/consultas/estatisticas",
        "/consultas/ocupacao-abrigos",
        f"/consultas/recomendar-animais?{query_match}",
    ]
    for rota in rotas_consulta:
        st, resp = req("GET", rota)
        assert st == 200, f"Erro em {rota}: {resp}"
        ok(f"GET {rota} -> HTTP 200")

    print("\n=== 6. LIMPEZA DOS REGISTROS DE TESTE (RESPEITANDO FKs) ===")
    assert req("DELETE", f"/devolucoes/{id_devolucao}")[0] == 204
    assert req("GET", f"/animais/{id_animal}")[1]["situacao_atual"] == "Adotado"
    ok("DELETE /devolucoes -> Registro removido e animal revertido para 'Adotado'")

    assert req("DELETE", f"/adocoes/{id_adocao}")[0] == 204
    assert req("GET", f"/animais/{id_animal}")[1]["situacao_atual"] == "Disponível"
    ok("DELETE /adocoes -> Registro removido e animal revertido para 'Disponível'")

    assert req("DELETE", f"/animais/{id_animal}")[0] == 204
    tel_2_enc = urllib.parse.quote(tel_2, safe="")
    assert req("DELETE", f"/adotantes/{id_adotante}/telefones/{tel_2_enc}")[0] == 204
    assert req("DELETE", f"/adotantes/{id_adotante}")[0] == 204
    ok("DELETE -> Animal, Telefone e Adotante temporários removidos")

    print(f"\nTODOS OS {total_ok} TESTES PASSARAM COM SUCESSO!")


if __name__ == "__main__":
    rodar_testes()