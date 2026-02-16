from fastapi import APIRouter, HTTPException
from typing import Dict, List, Optional
from pydantic import BaseModel
from ..logic.savings import get_best_cards, CardRecommendation
from ..data.mock_db import get_mock_cards

router = APIRouter()

class SpendProfile(BaseModel):
    monthly_spends: Dict[str, int]
    cibil_score: int

@router.post("/recommend", response_model=List[CardRecommendation])
async def recommend_cards(profile: SpendProfile):
    """
    Get credit card recommendations based on monthly spend profile and CIBIL score.
    """
    try:
        cards = get_mock_cards()
        recommendations = get_best_cards(
            spend_profile=profile.monthly_spends,
            cibil_score=profile.cibil_score,
            all_cards=cards
        )
        return recommendations
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
