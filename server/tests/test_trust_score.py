from decimal import Decimal

import pytest

from app.trust_score import calculate_profile_completeness, calculate_trust_score


def score(**changes):
    # Seed farmer 2 from the backlog; each test changes what it needs.
    data = {
        "completed_sales": 4,
        "cancelled_sales": 1,
        "on_time_deliveries": 3,
        "total_deliveries": 4,
        "stars": [5, 4, 3, 5],
        "profile_completeness": 100,
    }
    return calculate_trust_score(**(data | changes))


def test_backlog_farmer_2():
    result = score()
    assert result.score == Decimal("4.08")
    assert result.is_rated


def test_backlog_farmer_3():
    result = score(
        completed_sales=2,
        on_time_deliveries=0,
        total_deliveries=2,
        stars=[1, 2],
        profile_completeness=60,
    )
    assert result.score == Decimal("1.93")


def test_no_sales_is_unrated():
    result = score(
        completed_sales=0,
        cancelled_sales=0,
        on_time_deliveries=0,
        total_deliveries=0,
        stars=[],
    )
    assert result.score == Decimal("2.50")
    assert not result.is_rated
    assert result.completion_score is None


def test_missing_rating_is_left_out():
    result = score(stars=[])
    assert result.score == Decimal("4.03")
    assert result.rating_score is None


def test_missing_delivery_is_left_out():
    result = score(on_time_deliveries=0, total_deliveries=0)
    assert result.score == Decimal("4.21")
    assert result.delivery_score is None


def test_only_cancelled_sales_is_rated():
    result = score(
        completed_sales=0,
        on_time_deliveries=0,
        total_deliveries=0,
        stars=[],
    )
    assert result.is_rated
    assert result.score == Decimal("1.00")


@pytest.mark.parametrize(
    "changes",
    [
        {"completed_sales": -1},
        {"on_time_deliveries": 5},
        {"stars": [6]},
        {"profile_completeness": 101},
    ],
)
def test_impossible_input_is_refused(changes):
    with pytest.raises(ValueError):
        score(**changes)


PROFILE = {
    "first_name": "Ada",
    "last_name": "Test",
    "email": "ada@example.com",
    "phone": "+237600000000",
    "region_id": 1,
    "primary_crop_category": "Grains",
}


@pytest.mark.parametrize(
    "changes, percent",
    [
        ({}, 100),
        ({"phone": None}, 83),
        ({"first_name": "  "}, 83),
        (dict.fromkeys(PROFILE), 0),
    ],
)
def test_profile_completeness(changes, percent):
    assert calculate_profile_completeness(**(PROFILE | changes)) == percent
