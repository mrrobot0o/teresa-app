# Teresa App - Build Script
# This script builds the APK file

Write-Host "🐆 Building Teresa App..." -ForegroundColor Cyan
Write-Host ""

# Navigate to app directory
Set-Location "$PSScriptRoot\android-app"

# Check if Flutter is installed
$flutter = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutter) {
    Write-Host "❌ Flutter is not installed!" -ForegroundColor Red
    Write-Host "Please install Flutter from: https://flutter.dev" -ForegroundColor Yellow
    exit 1
}

# Get dependencies
Write-Host "📦 Getting dependencies..." -ForegroundColor Cyan
flutter pub get

# Build APK
Write-Host ""
Write-Host "🔨 Building APK..." -ForegroundColor Cyan
flutter build apk --release

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Build successful!" -ForegroundColor Green
    Write-Host "📱 APK location: build\app\outputs\flutter-apk\app-release.apk" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To install on device:" -ForegroundColor Cyan
    Write-Host "  flutter install" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "❌ Build failed!" -ForegroundColor Red
    exit 1
}
