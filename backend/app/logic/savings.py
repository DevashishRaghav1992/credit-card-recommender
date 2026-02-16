from typing import List, Dict, Optional
from pydantic import BaseModel

# Data Models
class RewardRule(BaseModel):
    category: str
    reward_type: str  # 'cashback', 'points', 'miles'
    reward_rate: float
    min_spend: int = 0
    max_cap: Optional[int] = None
    spend_unit: int = 100
    points_value_in_inr: float = 1.0

class CreditCard(BaseModel):
    id: str  # UUID
    name: str
    bank: str
    annual_fee: int
    waive_off_amount: Optional[int] = None
    min_cibil_score: int = 700  # Default minimum CIBIL
    reward_rules: List[RewardRule]

class CardRecommendation(BaseModel):
    card_id: str
    card_name: str
    bank: str
    total_monthly_reward_value: float
    net_annual_benefit: float
    category_tag: str = "Standard" # Best Match, Max Savings, etc.
    breakdown: Dict[str, float]  # Category -> Reward Value

# Core Logic
def calculate_rewards(spend_profile: Dict[str, int], card: CreditCard) -> CardRecommendation:
    """
    Calculate the total monthly reward value for a given card based on user spend.
    """
    total_reward_value = 0.0
    breakdown = {}

    # Define a default rule or catch-all if needed (handling 'all_other')
    # Use a dictionary for faster lookup if rules are unique per category
    # But for now, iterate to support multiple rules (though usually one per category)
    
    # Pre-process rules for easier access
    rules_map = {rule.category: rule for rule in card.reward_rules}
    default_rule = rules_map.get('all_other')

    for category, amount in spend_profile.items():
        if amount <= 0:
            continue
            
        rule = rules_map.get(category)
        
        # If no specific rule, use default 'all_other' if available
        if not rule:
            rule = default_rule
            
        if not rule:
            # No reward for this category
            breakdown[category] = 0.0
            continue

        # Check minimum spend
        if amount < rule.min_spend:
            breakdown[category] = 0.0
            continue

        # Calculate raw points/cashback
        # Floor division for units (e.g., 150 spend for 2 points -> 150/100 = 1 unit * 2 = 2 points? usually integer units)
        # Using simple ratio: (amount / spend_unit) * reward_rate
        
        units = amount / rule.spend_unit
        raw_reward = units * rule.reward_rate
        
        # Convert to INR value
        reward_in_inr = raw_reward
        if rule.reward_type in ['points', 'miles']:
            reward_in_inr = raw_reward * rule.points_value_in_inr
            
        # Apply Capping
        if rule.max_cap is not None:
             # Max cap is usually on the reward amount, not spend amount
             # Assuming max_cap is in Reward Units (Points or Cashback Amount)
             
             # If reward type is points, cap is in points. 
             # We need to cap the *raw_reward* first.
             if raw_reward > rule.max_cap:
                 raw_reward = rule.max_cap
                 # Recalculate INR value based on capped reward
                 if rule.reward_type in ['points', 'miles']:
                     reward_in_inr = raw_reward * rule.points_value_in_inr
                 else:
                     reward_in_inr = raw_reward

        total_reward_value += reward_in_inr
        breakdown[category] = reward_in_inr

    # Annual Benefit Calculation
    # Monthly Reward * 12 - Annual Fee
    # (Simplified: logic for fee waiver can be added later)
    net_annual_benefit = (total_reward_value * 12) - card.annual_fee

    return CardRecommendation(
        card_id=card.id,
        card_name=card.name,
        bank=card.bank,
        total_monthly_reward_value=total_reward_value,
        net_annual_benefit=net_annual_benefit,
        breakdown=breakdown
    )

def get_best_cards(spend_profile: Dict[str, int], cibil_score: int, all_cards: List[CreditCard]) -> List[CardRecommendation]:
    """
    Rank cards based on Net Annual Benefit and CIBIL eligibility.
    """
    recommendations = []
    
    for card in all_cards:
        # CIBIL Filter
        if cibil_score < card.min_cibil_score:
            continue

        rec = calculate_rewards(spend_profile, card)
        
        # Categorization Logic
        if rec.net_annual_benefit > 5000 and card.annual_fee == 0:
             rec.category_tag = "Max Savings"
        elif rec.net_annual_benefit > 10000:
             rec.category_tag = "Premium Pick"
        else:
             rec.category_tag = "Best Match"

        recommendations.append(rec)
        
    # Sort by Net Annual Benefit descending
    recommendations.sort(key=lambda x: x.net_annual_benefit, reverse=True)
    
    return recommendations
