from typing import List
from ..logic.savings import CreditCard, RewardRule

# Mock Data matching seed.sql
def get_mock_cards() -> List[CreditCard]:
    return [
        CreditCard(
            id="11111111-1111-1111-1111-111111111111",
            name="Millennia Credit Card",
            bank="HDFC Bank",
            annual_fee=1000,
            waive_off_amount=100000,
            reward_rules=[
                RewardRule(category="online_shopping", reward_type="cashback", reward_rate=5.0, max_cap=1000, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="wallet_load", reward_type="cashback", reward_rate=1.0, max_cap=1000, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="all_other", reward_type="cashback", reward_rate=1.0, max_cap=1000, spend_unit=100, points_value_in_inr=1.0)
            ]
        ),
        CreditCard(
            id="22222222-2222-2222-2222-222222222222",
            name="Cashback SBI Card",
            bank="SBI Card",
            annual_fee=999,
            waive_off_amount=200000,
            reward_rules=[
                RewardRule(category="online_shopping", reward_type="cashback", reward_rate=5.0, max_cap=5000, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="all_other", reward_type="cashback", reward_rate=1.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0)
            ]
        ),
        CreditCard(
            id="33333333-3333-3333-3333-333333333333",
            name="ACE Credit Card",
            bank="Axis Bank",
            annual_fee=499,
            waive_off_amount=200000,
            reward_rules=[
                RewardRule(category="upi", reward_type="cashback", reward_rate=2.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="utilities", reward_type="cashback", reward_rate=5.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="all_other", reward_type="cashback", reward_rate=1.5, max_cap=None, spend_unit=100, points_value_in_inr=1.0)
            ]
        ),
        CreditCard(
            id="44444444-4444-4444-4444-444444444444",
            name="Amazon Pay ICICI Credit Card",
            bank="ICICI Bank",
            annual_fee=0,
            waive_off_amount=0,
            reward_rules=[
                RewardRule(category="online_shopping", reward_type="cashback", reward_rate=5.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="dining", reward_type="cashback", reward_rate=2.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="travel", reward_type="cashback", reward_rate=2.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="all_other", reward_type="cashback", reward_rate=1.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0)
            ]
        ),
        CreditCard(
            id="77777777-7777-7777-7777-777777777777",
            name="Flipkart Axis Bank Credit Card",
            bank="Axis Bank",
            annual_fee=500,
            waive_off_amount=200000,
            reward_rules=[
                RewardRule(category="online_shopping", reward_type="cashback", reward_rate=5.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="travel", reward_type="cashback", reward_rate=4.0, max_cap=None, spend_unit=100, points_value_in_inr=1.0),
                RewardRule(category="all_other", reward_type="cashback", reward_rate=1.5, max_cap=None, spend_unit=100, points_value_in_inr=1.0)
            ]
        )
    ]
