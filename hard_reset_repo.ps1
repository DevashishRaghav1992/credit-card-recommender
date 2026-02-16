# Hard Reset Repo
Write-Host "--- Performing Hard Reset of Repository ---"

# 1. Remove existing git history (This solves the "history contains large file" issue)
if (Test-Path .git) {
    Remove-Item .git -Recurse -Force
    Write-Host "Removed old git history."
}

# 2. Re-initialize
git init
git config --local user.email "you@example.com"
git config --local user.name "Your Name"

# 3. Add files (The .gitignore now has *.mp4, so the video will be SKIPPED)
git add .
Write-Host "Staged files (Video should be ignored now)."

# 4. Commit
git commit -m "Fresh start - Credit Card Recommender"

# 5. Push
git branch -M main
git remote add origin https://github.com/DevashishRaghav1992/credit-card-recommender.git
Write-Host "--- Pushing to GitHub ---"
git push -u -f origin main

Write-Host "---------------------------------------------------"
Write-Host "Success! The code should now be on GitHub."
