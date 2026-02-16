"use client"

import { useState } from "react"
import { Card, CardHeader, CardContent, CardTitle, CardDescription, CardFooter } from "@/components/ui/card"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Slider } from "@/components/ui/slider"
import { Label } from "@/components/ui/label"
import { Input } from "@/components/ui/input"
import { Loader2 } from "lucide-react"

interface Recommendation {
    card_id: string
    card_name: string
    bank: string
    total_monthly_reward_value: number
    net_annual_benefit: number
    category_tag: string
    breakdown: Record<string, number>
}

interface SpendProfile {
    monthly_spends: Record<string, number>
    cibil_score: number
}

export function RecommendationDashboard() {
    const [spends, setSpends] = useState<Record<string, number>>({
        dining: 5000,
        online_shopping: 5000,
        travel: 2000,
        fuel: 3000,
        upi: 5000,
        utilities: 2000,
        all_other: 5000
    })
    const [cibil, setCibil] = useState(750)
    const [recommendations, setRecommendations] = useState<Recommendation[]>([])
    const [loading, setLoading] = useState(false)
    const [hasSearched, setHasSearched] = useState(false)

    const fetchRecommendations = async () => {
        setLoading(true)
        try {
            const response = await fetch("https://chubby-falcons-boil.loca.lt/api/v1/recommend", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json",
                    "Bypass-Tunnel-Reminder": "true"
                },
                body: JSON.stringify({ monthly_spends: spends, cibil_score: cibil })
            })
            const data = await response.json()
            setRecommendations(data)
            setHasSearched(true)
        } catch (error) {
            console.error("Failed to fetch recommendations:", error)
        } finally {
            setLoading(false)
        }
    }

    const updateSpend = (category: string, value: number) => {
        setSpends(prev => ({ ...prev, [category]: value }))
    }

    return (
        <div className="container mx-auto p-4 space-y-8">
            <Card>
                <CardHeader>
                    <CardTitle>Your Spending Profile</CardTitle>
                    <CardDescription>Enter your monthly expenses to find the best cards.</CardDescription>
                </CardHeader>
                <CardContent className="grid gap-6 md:grid-cols-2">
                    <div className="space-y-4">
                        <Label>CIBIL Score: {cibil}</Label>
                        <Slider
                            value={[cibil]}
                            min={300}
                            max={900}
                            step={1}
                            onValueChange={(vals) => setCibil(vals[0])}
                        />
                    </div>
                    {Object.entries(spends).map(([category, amount]) => (
                        <div key={category} className="space-y-2">
                            <Label className="capitalize">{category.replace('_', ' ')}: ₹{amount}</Label>
                            <Slider
                                value={[amount]}
                                min={0}
                                max={50000}
                                step={500}
                                onValueChange={(vals) => updateSpend(category, vals[0])}
                            />
                        </div>
                    ))}
                </CardContent>
                <CardFooter>
                    <Button onClick={fetchRecommendations} disabled={loading} className="w-full">
                        {loading ? <Loader2 className="mr-2 h-4 w-4 animate-spin" /> : "Get Recommendations"}
                    </Button>
                </CardFooter>
            </Card>

            <div className="grid gap-6 md:grid-cols-1 lg:grid-cols-2 xl:grid-cols-3">
                {recommendations.map((rec) => (
                    <Card key={rec.card_id} className={`border-2 ${rec.category_tag === 'Best Match' ? 'border-primary' : ''}`}>
                        <CardHeader>
                            <div className="flex justify-between items-start">
                                <div>
                                    <CardTitle>{rec.card_name}</CardTitle>
                                    <CardDescription>{rec.bank}</CardDescription>
                                </div>
                                <Badge variant={rec.category_tag === 'Best Match' ? 'default' : 'secondary'}>{rec.category_tag}</Badge>
                            </div>
                        </CardHeader>
                        <CardContent className="space-y-2">
                            <div className="flex justify-between font-semibold">
                                <span>Net Annual Benefit:</span>
                                <span className="text-green-600">₹{rec.net_annual_benefit.toFixed(0)}</span>
                            </div>
                            <div className="flex justify-between text-sm">
                                <span>Monthly Rewards:</span>
                                <span>₹{rec.total_monthly_reward_value.toFixed(0)}</span>
                            </div>
                            <div className="text-xs text-muted-foreground mt-4">
                                Top Category: {Object.entries(rec.breakdown).sort((a, b) => b[1] - a[1])[0][0]} (₹{Object.entries(rec.breakdown).sort((a, b) => b[1] - a[1])[0][1].toFixed(0)})
                            </div>
                        </CardContent>
                        <CardFooter>
                            <Button className="w-full" variant="outline">View Details</Button>
                        </CardFooter>
                    </Card>
                ))}
                {hasSearched && recommendations.length === 0 && (
                    <div className="col-span-full text-center text-muted-foreground">
                        No cards found matching your criteria. Try improving your CIBIL score.
                    </div>
                )}
            </div>
        </div>
    )
}
