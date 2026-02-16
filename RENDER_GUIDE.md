# Deploy Backend to Render

1.  **Go to [Render.com](https://render.com/)** and Sign Up / Log In.
2.  Click **"New + "** and select **"Web Service"**.
3.  Connect your GitHub account and select the repository: `credit-card-recommender`.
4.  **Configuration**:
    - **Name**: `credit-card-backend` (or similar)
    - **Region**: Closest to you (e.g., Singapore)
    - **Branch**: `main`
    - **Root Directory**: `backend` (Important!)
    - **Runtime**: `Python 3`
    - **Build Command**: `pip install -r requirements.txt`
    - **Start Command**: `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
5.  Select **"Free"** instance type.
6.  Click **"Create Web Service"**.

### Wait for Deployment
- It will take a few minutes.
- Once done, you will see a URL at the top left (e.g., `https://credit-card-backend-xyz.onrender.com`).
- **Copy this URL.**

### Next Step
Tell me the **Render URL** when you have it. I will update the frontend to use it.
