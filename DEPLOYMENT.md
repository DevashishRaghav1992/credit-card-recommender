# Deployment Guide - Credit Card Recommender

Currently, the application runs locally on your machine (`localhost`). To share it with others, you have two main options: **Production Deployment** (Recommended) or **Temporary Tunneling**.

## Option 1: Production Deployment (Recommended)
This gives you a permanent URL (e.g., `https://your-app.vercel.app`) that works 24/7.

### 1. Backend (Render / Railway)
The backend needs to be hosted where Python sets exist.
1.  Push your code to **GitHub**.
2.  Sign up for [Render](https://render.com/) or [Railway](https://railway.app/).
3.  Create a new **Web Service** connected to your repo.
4.  **Build Command**: `pip install -r requirements.txt`
5.  **Start Command**: `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
6.  Copy the URL (e.g., `https://cr1-backend.onrender.com`).

### 2. Frontend (Vercel)
1.  Update `frontend/components/RecommendationDashboard.tsx`:
    - Change `http://localhost:8000` to your new Backend URL.
2.  Push changes to GitHub.
3.  Sign up for [Vercel](https://vercel.com/).
4.  Import your repository.
5.  Vercel will auto-detect Next.js. Click **Deploy**.
6.  You will get a URL (e.g., `https://cr-1-frontend.vercel.app`).

## Option 2: Temporary Tunneling (Quick & Easy)
This creates a temporary public link to your local machine. **The link dies when you stop the terminal.**

### Prerequisites
- Install `localtunnel`: `npm install -g localtunnel`

### Steps
1.  **Start Backend** (Terminal 1):
    ```powershell
    cd backend
    .\venv\Scripts\activate
    uvicorn app.main:app --reload --port 8000
    ```
2.  **Expose Backend** (Terminal 2):
    ```powershell
    lt --port 8000
    # Copy the URL (e.g., https://stupid-fox-55.loca.lt)
    ```
3.  **Update Frontend**:
    - Open `frontend/components/RecommendationDashboard.tsx`.
    - Replace `http://localhost:8000` with the Backend Tunnel URL.
    - Save.
4.  **Start Frontend** (Terminal 3):
    ```powershell
    cd frontend
    npm run dev
    ```
5.  **Expose Frontend** (Terminal 4):
    ```powershell
    lt --port 3000
    # Copy this URL. This is the link you share!
    ```

> **Note**: For `localtunnel` users may see a "Click to Continue" page first.
