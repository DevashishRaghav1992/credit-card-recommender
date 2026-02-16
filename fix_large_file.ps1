# Fix Large File Error
Write-Host "--- Removing Large File from Commit ---"

# 1. Soft reset to undo the last commit but keep changes staged
git reset --soft HEAD~1

# 2. Unstage the large file (it will remain on your disk, but not in git)
git reset HEAD "Recording 2026-02-16 082108.mp4"

# 3. Commit again (now without the large file)
git commit -m "Initial commit (without large video)"
Write-Host "Re-committed without the video file."

# 4. Push
Write-Host "--- Pushing to GitHub ---"
git push -u origin main

Write-Host "---------------------------------------------------"
Write-Host "Fixed! The video file is still on your computer, but ignored by Git."
