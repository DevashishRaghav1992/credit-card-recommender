# Deploy Script

Write-Host "Step 1: Starting Backend Tunnel..."
Write-Host "Please install localtunnel globally if not already installed: npm install -g localtunnel"
Write-Host "Run this in a separate terminal: lt --port 8000"
Write-Host "Copy the URL (e.g., https://your-url.loca.lt) and paste it here:"

$tunnelUrl = Read-Host "Tunnel URL"

if (-not $tunnelUrl) {
    Write-Error "No URL provided. Exiting."
    exit 1
}

$frontendFile = "c:\Users\LENOVO\Documents\CR-1\frontend\components\RecommendationDashboard.tsx"
$content = Get-Content $frontendFile -Raw
$newContent = $content -replace "http://localhost:8000", $tunnelUrl

Set-Content -Path $frontendFile -Value $newContent
Write-Host "Updated frontend with Tunnel URL: $tunnelUrl"

Write-Host "Step 2: Deploying to Vercel..."
cd c:\Users\LENOVO\Documents\CR-1\frontend
& "C:\Program Files\nodejs\npx.cmd" vercel

Write-Host "Deployment Complete!"
