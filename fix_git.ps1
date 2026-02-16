# Fix Git and Push
Write-Host "--- Fixing Git Setup ---"

# 1. Configure Local Identity (Required for commit)
# We set this locally for THIS repository only, so it doesn't mess up global config
git config --local user.email "you@example.com"
git config --local user.name "Your Name"
Write-Host "Configured local git identity."

# 2. Add Files
git add .
Write-Host "Staged all files."

# 3. Commit
# The || true part ensures the script continues even if there's nothing new to commit
git commit -m "Initial commit" 
Write-Host "Committed changes."

# 4. Rename Branch
git branch -M main
Write-Host "Renamed branch to 'main'."

# 5. Push
Write-Host "--- Pushing to GitHub ---"
Write-Host "If a login window pops up, please sign in."
git push -u origin main

Write-Host "---------------------------------------------------"
Write-Host "Done! If you see 'Branch 'main' set up to track...', it worked."
Write-Host "If you see an error about 'remote origin already exists', that is fine."
