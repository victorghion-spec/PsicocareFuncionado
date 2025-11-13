# Script PowerShell para iniciar TUDO (MySQL, API, Frontend)
# Uso: .\start_all.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  🚀 INICIANDO PSICOCARE COMPLETO" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Verificar MySQL
Write-Host "1️⃣ Verificando MySQL..." -ForegroundColor Yellow
try {
    # Tentar conectar no MySQL
    $mysqlTest = mysql -u root -e "SELECT 1;" 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ MySQL está rodando!" -ForegroundColor Green
    } else {
        Write-Host "   ❌ MySQL não está rodando!" -ForegroundColor Red
        Write-Host "   💡 Inicie o MySQL pelo XAMPP ou MySQL Workbench" -ForegroundColor Yellow
        Write-Host ""
        $resposta = Read-Host "Deseja continuar mesmo assim? (s/n)"
        if ($resposta -ne "s" -and $resposta -ne "S") {
            exit 1
        }
    }
} catch {
    Write-Host "   ⚠️  Não foi possível verificar MySQL. Certifique-se de que está rodando!" -ForegroundColor Yellow
}

# 2. Verificar se o banco existe
Write-Host ""
Write-Host "2️⃣ Verificando banco de dados..." -ForegroundColor Yellow
$dbPath = Join-Path $PSScriptRoot "database\psicocare.sql"
if (Test-Path $dbPath) {
    Write-Host "   ✅ Arquivo SQL encontrado: $dbPath" -ForegroundColor Green
    Write-Host "   💡 Importe o banco se ainda não importou:" -ForegroundColor Yellow
    Write-Host "      mysql -u root < database\psicocare.sql" -ForegroundColor White
} else {
    Write-Host "   ⚠️  Arquivo SQL não encontrado" -ForegroundColor Yellow
}

# 3. Iniciar API
Write-Host ""
Write-Host "3️⃣ Iniciando API..." -ForegroundColor Yellow
$apiPath = Join-Path (Split-Path $PSScriptRoot -Parent) "PsicoCare-API-main"
if (Test-Path $apiPath) {
    Write-Host "   📁 Pasta da API: $apiPath" -ForegroundColor Cyan
    Write-Host "   🚀 Iniciando em nova janela..." -ForegroundColor Green
    Start-Process pwsh -ArgumentList "-NoExit", "-Command", "cd '$apiPath'; Write-Host '🔌 API PsicoCare' -ForegroundColor Green; npm run dev"
    Start-Sleep -Seconds 3
} else {
    Write-Host "   ❌ Pasta da API não encontrada: $apiPath" -ForegroundColor Red
}

# 4. Iniciar Frontend
Write-Host ""
Write-Host "4️⃣ Iniciando Frontend..." -ForegroundColor Yellow
$frontPath = Join-Path (Split-Path $PSScriptRoot -Parent) "PsicoCare-Front-main"
if (Test-Path $frontPath) {
    Write-Host "   📁 Pasta do Frontend: $frontPath" -ForegroundColor Cyan
    Write-Host "   🚀 Iniciando em nova janela..." -ForegroundColor Green
    Start-Process pwsh -ArgumentList "-NoExit", "-Command", "cd '$frontPath'; Write-Host '📱 Frontend PsicoCare' -ForegroundColor Green; npm start"
    Start-Sleep -Seconds 5
} else {
    Write-Host "   ❌ Pasta do Frontend não encontrada: $frontPath" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✅ TUDO INICIADO!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 URLs:" -ForegroundColor Yellow
Write-Host "   API: http://localhost:3333" -ForegroundColor Cyan
Write-Host "   Frontend: http://localhost:8081" -ForegroundColor Cyan
Write-Host ""
Write-Host "💡 Para parar os serviços, feche as janelas do PowerShell" -ForegroundColor Gray
Write-Host ""
Write-Host "🧪 Para executar os testes:" -ForegroundColor Yellow
Write-Host "   cd robotframework" -ForegroundColor White
Write-Host "   .\run_tests.ps1" -ForegroundColor White

