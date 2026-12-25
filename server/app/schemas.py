from pydantic import BaseModel, Field


class FarmCreate(BaseModel):
    name: str = Field(min_length=1)
    location: str = Field(min_length=1)
    soil_moisture: float = Field(ge=0, le=100)
    pest_risk: float = Field(ge=0, le=100)
    yield_kg_per_ha: float = Field(ge=0)


class FarmOut(FarmCreate):
    id: int
    quality_score: float


class QualityScoreOut(BaseModel):
    farm_id: int
    quality_score: float
