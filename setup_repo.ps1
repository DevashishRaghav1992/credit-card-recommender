# Setup Git Repo
Write-Host "Initializing Git Repository..."
git init

Write-Host "Adding files..."
git add .

Write-Host "Committing..."
git commit -m "Initial commit - Credit Card Recommender App"

Write-Host "---------------------------------------------------"
Write-Host "Repository Initialized!"
Write-Host "---------------------------------------------------"
Write-Host "NEXT STEPS:"
Write-Host "1. Go to GitHub.com and create a new repository named 'credit-card-recommender'"
Write-Host "2. Copy the URL (e.g., https://github.com/StartYourOwnISP/credit-card-recommender.git)"
Write-Host "3. Run the following commands:"
Write-Host "   git branch -M main"
Write-Host "   git remote add origin <PASTE_URL_HERE>"
Write-Host "   git push -u origin main"
