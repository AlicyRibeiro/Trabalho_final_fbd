"""Modelos Pydantic (validação de entrada) espelhando as tabelas da Entrega 3."""
from datetime import date
from typing import Literal, Optional

from pydantic import BaseModel, Field, create_model

SexoAnimal = Literal["M", "F"]
PorteAnimal = Literal["Pequeno", "Médio", "Grande"]
SituacaoAnimal = Literal["Em Abrigo", "Disponível", "Em Tratamento", "Adotado", "Devolvido"]


def make_update_model(model: type[BaseModel]) -> type[BaseModel]:
    """Gera a versão do modelo com todos os campos opcionais (para PUT/PATCH parcial)."""
    campos = {n: (Optional[f.annotation], None) for n, f in model.model_fields.items()}
    return create_model(f"{model.__name__}Update", **campos)


class Animal(BaseModel):
    nome: str = Field(max_length=100)
    especie: str = Field(max_length=50)
    raca: Optional[str] = Field(None, max_length=50)
    sexo: Optional[SexoAnimal] = Field(None, description="M ou F")
    idade_aproximada: Optional[int] = Field(None, ge=0)
    porte: Optional[PorteAnimal] = Field(None, description="Pequeno, Médio ou Grande")
    caracteristicas: Optional[str] = None
    situacao_atual: SituacaoAnimal = Field(
        default="Disponível",
        description="Em Abrigo, Disponível, Em Tratamento, Adotado ou Devolvido",
    )


class Responsavel(BaseModel):
    cpf: str = Field(max_length=15)
    nome: str = Field(max_length=100)
    email: Optional[str] = Field(None, max_length=100)


class Abrigo(BaseModel):
    nome: str = Field(max_length=100)
    rua: Optional[str] = Field(None, max_length=100)
    numero: Optional[int] = None
    bairro: Optional[str] = Field(None, max_length=50)
    cidade: Optional[str] = Field(None, max_length=50)
    capacidade: Optional[int] = Field(None, ge=0)
    email: Optional[str] = Field(None, max_length=100)


class Veterinario(BaseModel):
    crmv: str = Field(max_length=20)
    nome: str = Field(max_length=100)
    email: Optional[str] = Field(None, max_length=100)


class Adotante(BaseModel):
    cpf: str = Field(max_length=15)
    nome: str = Field(max_length=100)
    rua: Optional[str] = Field(None, max_length=100)
    numero: Optional[int] = None
    bairro: Optional[str] = Field(None, max_length=50)
    cidade: Optional[str] = Field(None, max_length=50)
    cep: Optional[str] = Field(None, max_length=20)
    email: Optional[str] = Field(None, max_length=100)


class Resgate(BaseModel):
    data_resgate: date
    local_resgate: Optional[str] = Field(None, max_length=150)
    situacao_encontrada: Optional[str] = Field(None, max_length=100)
    id_animal: int
    id_responsavel: int


class PermanenciaAbrigo(BaseModel):
    data_entrada: date
    data_saida: Optional[date] = None
    id_animal: int
    id_abrigo: int


class AtendimentoVeterinario(BaseModel):
    data_atendimento: date
    procedimento: str = Field(max_length=100)
    diagnostico: Optional[str] = None
    observacoes: Optional[str] = None
    id_animal: int
    id_veterinario: int


class Adocao(BaseModel):
    data_adocao: date
    observacoes: Optional[str] = None
    id_animal: int
    id_adotante: int


class Devolucao(BaseModel):
    data_devolucao: date
    motivo: str
    situacao_pos_retorno: Optional[str] = Field(None, max_length=100)
    id_adocao: int


class Telefone(BaseModel):
    numero: str = Field(max_length=20)
