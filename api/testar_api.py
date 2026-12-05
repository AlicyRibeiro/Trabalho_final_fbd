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
    print("=== 1. TESTANDO RAIZ E LISTAGENS ===")
    status, data = req("GET", "/")
    assert status == 200, f"Falha na raiz: {data}"
    print("[OK] GET / ->", data["mensagem"])

    status, animais = req("GET", "/animais?limit=5")
    assert status == 200
    print(f"[OK] GET /animais -> {len(animais)} registros retornados")

    print("\n=== 2. TESTANDO CRUD COMPLETO EM /animais ===")
    novo_animal = {
        "nome": "Rex Teste Automatizado",
        "especie": "Canino",
        "raca": "SRD",
        "sexo": "M",
        "idade_aproximada": 3,
        "porte": "Médio",
        "caracteristicas": "Criado pelo script testar_api.py",
        "situacao_atual": "Disponível",
    }
    status, criado = req("POST", "/animais", novo_animal)
    assert status == 201, f"Erro no POST /animais: {criado}"
    id_animal = criado["id_animal"]
    print(f"[OK] POST /animais -> Criado com id_animal={id_animal}")

    status, buscado = req("GET", f"/animais/{id_animal}")
    assert status == 200 and buscado["nome"] == "Rex Teste Automatizado"
    print(f"[OK] GET /animais/{id_animal} -> Encontrado com sucesso")

    status, atualizado = req("PUT", f"/animais/{id_animal}", {"porte": "Grande"})
    assert status == 200 and atualizado["porte"] == "Grande"
    print(f"[OK] PUT /animais/{id_animal} -> Porte atualizado para Grande")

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
    print(f"[OK] POST /adotantes -> Criado com id_adotante={id_adotante}")

    tel_1 = "(88) 99999-0001"
    tel_2 = "(88) 98888-0002"
    st1, _ = req("POST", f"/adotantes/{id_adotante}/telefones", {"numero": tel_1})
    st2, _ = req("POST", f"/adotantes/{id_adotante}/telefones", {"numero": tel_2})
    assert st1 == 201 and st2 == 201, "Erro ao cadastrar telefones multivalorados"

    _, lista_tels = req("GET", f"/adotantes/{id_adotante}/telefones")
    assert len(lista_tels) == 2
    print(f"[OK] POST & GET /adotantes/{id_adotante}/telefones -> {len(lista_tels)} telefones vinculados")

    tel_1_enc = urllib.parse.quote(tel_1, safe="")
    st_del_tel, _ = req("DELETE", f"/adotantes/{id_adotante}/telefones/{tel_1_enc}")
    assert st_del_tel == 204
    print(f"[OK] DELETE /adotantes/{id_adotante}/telefones/{tel_1} -> HTTP 204")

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
    print(f"[OK] POST /adocoes -> Adoção {id_adocao} registrada")

    _, animal_status = req("GET", f"/animais/{id_animal}")
    assert animal_status["situacao_atual"] == "Adotado"
    print("[OK] Regra de negócio (Adoção) -> Animal marcado como 'Adotado'")

    status_dup, _ = req("POST", "/adocoes", adocao_payload)
    assert status_dup == 409, f"Esperava 409 na adoção duplicada, veio {status_dup}"
    print("[OK] Bloqueio de adoção duplicada -> Retornou HTTP 409")

    devolucao_payload = {
        "data_devolucao": "2026-12-05",
        "motivo": "Inadaptação ao espaço do apartamento (teste automatizado)",
        "situacao_pos_retorno": "Saudável",
        "id_adocao": id_adocao,
    }
    status, dev_criada = req("POST", "/devolucoes", devolucao_payload)
    assert status == 201, f"Erro ao registrar devolução: {dev_criada}"
    id_devolucao = dev_criada["id_devolucao"]
    print(f"[OK] POST /devolucoes -> Devolução {id_devolucao} registrada")

    _, animal_devolvido = req("GET", f"/animais/{id_animal}")
    assert animal_devolvido["situacao_atual"] == "Devolvido"
    print("[OK] Regra de negócio (Devolução) -> Animal marcado como 'Devolvido'")

    status_dev_dup, _ = req("POST", "/devolucoes", devolucao_payload)
    assert status_dev_dup == 409, f"Esperava 409 na devolução duplicada (1:1), veio {status_dev_dup}"
    print("[OK] Restrição UNIQUE (1:1) em devolução -> Retornou HTTP 409")

    print("\n=== 5. TESTANDO CONSULTAS ESPECIAIS (JOIN E UNION ALL) ===")
    for rota in [
        "/health",
        f"/animais/{id_animal}/historico",
        "/consultas/animais-disponiveis",
        "/consultas/animais-em-abrigo",
        "/consultas/resgates-detalhados",
        "/consultas/estatisticas",
    ]:
        st, resp = req("GET", rota)
        assert st == 200, f"Erro em {rota}: {resp}"
        print(f"[OK] GET {rota} -> HTTP 200")

    print("\n=== 6. LIMPEZA DOS REGISTROS DE TESTE (RESPEITANDO FKs) ===")
    assert req("DELETE", f"/devolucoes/{id_devolucao}")[0] == 204
    assert req("GET", f"/animais/{id_animal}")[1]["situacao_atual"] == "Adotado"
    assert req("DELETE", f"/adocoes/{id_adocao}")[0] == 204
    assert req("GET", f"/animais/{id_animal}")[1]["situacao_atual"] == "Disponível"
    assert req("DELETE", f"/animais/{id_animal}")[0] == 204
    tel_2_enc = urllib.parse.quote(tel_2, safe="")
    assert req("DELETE", f"/adotantes/{id_adotante}/telefones/{tel_2_enc}")[0] == 204
    assert req("DELETE", f"/adotantes/{id_adotante}")[0] == 204
    print("[OK] DELETE -> Devolução, Adoção, Animal, Telefone e Adotante removidos")

    print("\nTODOS OS 16 TESTES PASSARAM COM SUCESSO!")


if __name__ == "__main__":
    rodar_testes()