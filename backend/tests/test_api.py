from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_read_main():
    response = client.get("/")
    assert response.status_code == 200
    assert response.json() == {"message": "Welcome to the Indian Credit Card Recommender Platform API"}

def test_recommend_cards():
    payload = {
        "monthly_spends": {
            "grocery": 5000,
            "dining": 2000,
            "fuel": 3000
        },
        "cibil_score": 750
    }
    response = client.post("/api/v1/recommend", json=payload)
    assert response.status_code == 200
    data = response.json()
    assert isinstance(data, list)
    if len(data) > 0:
        assert "card_id" in data[0]
        assert "net_annual_benefit" in data[0]

def test_recommend_cards_invalid_cibil():
    # If we had validation for CIBIL < 300 or > 900
    # For now just checking basic type validation failure (missing field)
    payload = {
        "monthly_spends": {
            "grocery": 5000
        }
        # Missing cibil_score
    }
    response = client.post("/api/v1/recommend", json=payload)
    assert response.status_code == 422
