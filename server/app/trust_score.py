"""Farmer trust score (database design, section 7.1). No database, no web code."""

from collections.abc import Sequence
from dataclasses import dataclass
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction

WEIGHTS = {
    "completion": Fraction(40, 100),
    "delivery": Fraction(30, 100),
    "rating": Fraction(20, 100),
    "profile": Fraction(10, 100),
}
UNRATED_SCORE = Decimal("2.50")


@dataclass(frozen=True)
class TrustScore:
    score: Decimal
    is_rated: bool
    completion_score: Decimal | None = None
    delivery_score: Decimal | None = None
    rating_score: Decimal | None = None
    profile_score: Decimal | None = None


def _round(value: Fraction) -> Decimal:
    exact = Decimal(value.numerator) / Decimal(value.denominator)
    return exact.quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)


def calculate_trust_score(
    *,
    completed_sales: int,
    cancelled_sales: int,
    on_time_deliveries: int,
    total_deliveries: int,
    stars: Sequence[int],
    profile_completeness: int,
) -> TrustScore:
    """Return the score (0 to 5). A factor with no data is left out."""
    if completed_sales < 0 or cancelled_sales < 0:
        raise ValueError("sale counts cannot be negative")
    if not 0 <= on_time_deliveries <= total_deliveries:
        raise ValueError("on-time deliveries must be between 0 and total")
    if any(not 1 <= s <= 5 for s in stars):
        raise ValueError("stars must be from 1 to 5")
    if not 0 <= profile_completeness <= 100:
        raise ValueError("profile completeness must be from 0 to 100")

    sales = completed_sales + cancelled_sales
    if sales == 0:
        return TrustScore(score=UNRATED_SCORE, is_rated=False)

    factors = {
        "completion": Fraction(5 * completed_sales, sales),
        "profile": Fraction(5 * profile_completeness, 100),
    }
    if total_deliveries:
        factors["delivery"] = Fraction(5 * on_time_deliveries, total_deliveries)
    if stars:
        factors["rating"] = Fraction(sum(stars), len(stars))

    used_weight = sum(WEIGHTS[name] for name in factors)
    score = sum(WEIGHTS[name] * value for name, value in factors.items())

    return TrustScore(
        score=_round(score / used_weight),
        is_rated=True,
        **{f"{name}_score": _round(value) for name, value in factors.items()},
    )


def calculate_profile_completeness(
    *,
    first_name: str | None,
    last_name: str | None,
    email: str | None,
    phone: str | None,
    region_id: int | None,
    primary_crop_category: str | None,
) -> int:
    """Return the percent of the six counted fields that are filled."""
    fields = (first_name, last_name, email, phone, region_id, primary_crop_category)
    filled = sum(value is not None and str(value).strip() != "" for value in fields)
    return round(100 * filled / len(fields))
