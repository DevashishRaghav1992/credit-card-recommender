
import requests
import json
import time

# 1. Test Local Backend
print("--- 1. Testing Local Backend (http://localhost:8000) ---")
try:
    r = requests.get("http://localhost:8000/health")
    print(f"Status: {r.status_code}")
    print(f"Response: {r.text}")
except Exception as e:
    print(f"FAILED to connect to localhost: {e}")

# 2. Test Tunnel URL
tunnel_url = "https://chubby-falcons-boil.loca.lt"
print(f"\n--- 2. Testing Tunnel ({tunnel_url}) ---")
headers = {
    "Content-Type": "application/json",
    "Bypass-Tunnel-Reminder": "true",
    "User-Agent": "Mozilla/5.0" # Sometimes helps with strict firewalls
}

payload = {
    "monthly_spends": {
        "dining": 5000,
        "online_shopping": 5000
    },
    "cibil_score": 750
}

try:
    # First, just a GET to root to see if it reaches logic
    # Note: Our root is "/", but we want the API endpoint
    
    print("Sending POST request to /api/v1/recommend...")
    r = requests.post(
        f"{tunnel_url}/api/v1/recommend",
        headers=headers,
        json=payload
    )
    print(f"Status: {r.status_code}")
    if r.status_code == 200:
        print("SUCCESS! Data received:")
        print(str(r.json())[:200] + "...")
    else:
        print("ERROR Response:")
        print(r.text)
except Exception as e:
    print(f"FAILED to connect to Tunnel: {e}")
