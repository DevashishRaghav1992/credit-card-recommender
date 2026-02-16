"use client";

import { RecommendationDashboard } from "@/components/RecommendationDashboard";

export default function Home() {
  return (
    <main className="min-h-screen bg-background p-8">
      <header className="mb-8 text-center">
        <h1 className="text-4xl font-bold tracking-tight mb-2">🇮🇳 Indian Credit Card Recommender</h1>
        <p className="text-muted-foreground">Maximize your rewards based on your real spending habits.</p>
      </header>
      <RecommendationDashboard />
    </main>
  );
}
