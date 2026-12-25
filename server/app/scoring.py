def calculate_quality_score(
    soil_moisture: float,
    pest_risk: float,
    yield_kg_per_ha: float,
) -> float:
    moisture_score = max(0.0, 100.0 - abs(soil_moisture - 60.0) * 1.5)
    pest_score = max(0.0, 100.0 - pest_risk)
    yield_score = min(100.0, (yield_kg_per_ha / 5000.0) * 100.0)
    score = 0.35 * moisture_score + 0.35 * pest_score + 0.30 * yield_score
    return round(max(0.0, min(100.0, score)), 2)
