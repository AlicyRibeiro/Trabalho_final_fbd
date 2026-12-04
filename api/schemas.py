from pydantic import BaseModel
from typing import Optional
from datetime import date

# --- ANIMAL ---
class AnimalCreate(BaseModel):
    id_animal: Optional[int] = None
    nome: str
    especie: str
    raca: Optional[str] = "SRD"
    sexo: Optional[str] = "M"
    idade_aproximada: Optional[int] = None
    porte: Optional[str] = None
    caracteristicas: Optional[str] = None
    situacao_atual: str = "Disponível"

class AnimalUpdate(BaseModel):
    nome: Optional[str] = None
    especie: Optional[str] = None
    raca: Optional[str] = None
    sexo: Optional[str] = None
    idade_aproximada: Optional[int] = None
    porte: Optional[str] = None
    caracteristicas: Optional[str] = None
    situacao_atual: Optional[str] = None

# --- ADOTANTE ---
class AdotanteCreate(BaseModel):
    id_adotante: Optional[int] = None
    cpf: str
    nome: str
    rua: Optional[str] = None
    numero: Optional[int] = None
    bairro: Optional[str] = None
    cidade: Optional[str] = None
    cep: Optional[str] = None
    email: Optional[str] = None

# --- ADOÇÃO ---
class AdocaoCreate(BaseModel):
    id_adocao: Optional[int] = None
    data_adocao: date
    observacoes: Optional[str] = None
    id_animal: int
    id_adotante: int