# Architecture Documentation - Credit Card Recommender Platform

## System Overview
The platform consists of a modern frontend built with **Next.js** and a robust backend API powered by **FastAPI**. The system is designed to provide real-time credit card recommendations based on user spending patterns.

### Tech Stack
- **Frontend**: Next.js 15 (React 19), TailwindCSS, Shadcn UI
- **Backend**: FastAPI (Python 3.12)
- **Database**: Mock Data (Transitioning to Supabase PostgreSQL)
- **Testing**: Pytest (Backend), Playwright (E2E)

## Architecture Diagram
```mermaid
graph TD
    User[User] -->|Interacts| Frontend[Next.js Frontend]
    Frontend -->|API Requests (Axios/Fetch)| Backend[FastAPI Backend]
    Backend -->|Queries| DB[(Database / Mock Data)]
    Backend -->|Process| Logic[Recommendation Engine]
    Logic -->|Returns| Backend
    Backend -->|JSON Response| Frontend
    Frontend -->|Renders| User
```

## Setup & Usage

### Backend
1. Navigate to `backend/`
2. Create virtual env: `python -m venv venv`
3. Activate: `.\venv\Scripts\activate`
4. Install: `pip install -r requirements.txt`
5. Run: `python -m uvicorn app.main:app --reload --port 8000`

### Frontend
1. Navigate to `frontend/`
2. Install: `npm install`
3. Run: `npm run dev` (Starts on localhost:3000)

### Testing
- **Backend**: `pytest`
- **Frontend**: `npx playwright test`

## Future Scope: AI Vector Quantization
To improve recommendation accuracy, we plan to implement **AI-based Customer Segmentation**.

### Concept
Instead of rule-based logic, we will use **Vector Quantization (VQ)** to cluster users based on their spending behavior.

1. **Data Collection**: Collect granular spend data (Merchant Category Codes, timestamps, amounts).
2. **Embedding**: Convert user spend profiles into high-dimensional vectors.
3. **Quantization**: Use algorithms like **K-Means** or **Product Quantization (PQ)** to map users to discrete "Persona Codebooks" (e.g., "Frequent Flyer", "Gadget Lover").
4. **Recommendation**: Match Personas to specific Credit Card features optimized for that cluster.

```mermaid
graph LR
    UserSplends -->|Vectorize| Embeddings
    Embeddings -->|Quantize| Codebook[Persona Codebook]
    Codebook -->|Lookup| Recommendations
```
