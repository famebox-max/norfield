import json
from pathlib import Path

from fastapi import APIRouter, Depends, HTTPException, status

from app.auth import current_login
from app.schemas import FarmCreate, FarmOut, QualityScoreOut
from app.scoring import calculate_quality_score

router = APIRouter(
    prefix="/farms",
    tags=["farms"],
    dependencies=[Depends(current_login)],
)

DATA_FILE = Path(__file__).resolve().parents[2] / "data" / "farms.json"


def _load_farms() -> list[FarmOut]:
    if not DATA_FILE.exists():
        return []
    raw = json.loads(DATA_FILE.read_text(encoding="utf-8"))
    return [FarmOut(**item) for item in raw]


def _save_farms(farms: list[FarmOut]) -> None:
    DATA_FILE.parent.mkdir(parents=True, exist_ok=True)
    payload = [farm.model_dump() for farm in farms]
    DATA_FILE.write_text(json.dumps(payload, indent=2), encoding="utf-8")


@router.get("", response_model=list[FarmOut])
def list_farms() -> list[FarmOut]:
    return _load_farms()


@router.post("", response_model=FarmOut, status_code=status.HTTP_201_CREATED)
def create_farm(payload: FarmCreate) -> FarmOut:
    farms = _load_farms()
    next_id = max((f.id for f in farms), default=0) + 1
    score = calculate_quality_score(
        soil_moisture=payload.soil_moisture,
        pest_risk=payload.pest_risk,
        yield_kg_per_ha=payload.yield_kg_per_ha,
    )
    farm = FarmOut(id=next_id, quality_score=score, **payload.model_dump())
    farms.append(farm)
    _save_farms(farms)
    return farm


@router.get("/{farm_id}/quality-score", response_model=QualityScoreOut)
def get_quality_score(farm_id: int) -> QualityScoreOut:
    for farm in _load_farms():
        if farm.id == farm_id:
            return QualityScoreOut(farm_id=farm.id, quality_score=farm.quality_score)
    raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Farm not found")