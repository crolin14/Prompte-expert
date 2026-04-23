# Script d'automatisation Firebase Test Lab - Robo Test
# Projet: Prompt Expert

$PROJECT_ID = "prompt-expert-41ed8"
$APK_PATH = "build/app/outputs/flutter-apk/app-release.apk"

Write-Host "--- 1. Nettoyage et Build de l'APK (Release) ---" -ForegroundColor Cyan
flutter clean
flutter build apk --release

if (-not (Test-Path $APK_PATH)) {
    Write-Host "ERREUR: Le build de l'APK a échoué." -ForegroundColor Red
    exit 1
}

Write-Host "`n--- 2. Vérification de l'authentification GCloud ---" -ForegroundColor Cyan
# Vérifie si gcloud est installé
if (-not (Get-Command gcloud -ErrorAction SilentlyContinue)) {
    Write-Host "ERREUR: Google Cloud SDK (gcloud) n'est pas installé." -ForegroundColor Red
    Write-Host "Téléchargez-le ici: https://cloud.google.com/sdk/docs/install"
    exit 1
}

# Configuration du projet
gcloud config set project $PROJECT_ID

Write-Host "`n--- 3. Lancement du Test Robo sur Firebase ---" -ForegroundColor Yellow
Write-Host "Appareil cible: Google Pixel 6 (Android 13 / API 33)"

gcloud firebase test android run `
    --type robo `
    --app $APK_PATH `
    --robo-script robo_script.json `
    --device model=pixel6,version=33,locale=fr,orientation=portrait `
    --timeout 7m `
    --results-bucket="gs://$PROJECT_ID-test-results"

Write-Host "`n--- TEST TERMINÉ ---" -ForegroundColor Green
Write-Host "Consultez les résultats (vidéo, captures d'écran, logs) sur votre console Firebase."
