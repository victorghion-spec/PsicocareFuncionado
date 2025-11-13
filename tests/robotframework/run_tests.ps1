# Script PowerShell para executar testes Robot Framework
# Uso: .\run_tests.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  🧪 EXECUTANDO TESTES PSICOCARE" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar se o Robot Framework está instalado
try {
    $robotVersion = robot --version 2>&1
    Write-Host "✅ Robot Framework encontrado: $robotVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Robot Framework não encontrado!" -ForegroundColor Red
    Write-Host "   Instalando dependências..." -ForegroundColor Yellow
    pip install -r requirements.txt
}

Write-Host ""
Write-Host "Verificando se o app está rodando..." -ForegroundColor Yellow
Write-Host "  Frontend: ${URL_FRONTEND:=http://localhost:8081}" -ForegroundColor Cyan
Write-Host "  API: ${URL_API:=http://localhost:3333}" -ForegroundColor Cyan
Write-Host ""

# Perguntar se o app está rodando
$resposta = Read-Host "O app está rodando? (s/n)"
if ($resposta -ne "s" -and $resposta -ne "S") {
    Write-Host "❌ Inicie o app primeiro!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Comandos para iniciar:" -ForegroundColor Yellow
    Write-Host "  1. Inicie o MySQL (XAMPP)" -ForegroundColor White
    Write-Host "  2. cd ..\PsicoCare-API-main" -ForegroundColor White
    Write-Host "  3. npm run dev" -ForegroundColor White
    Write-Host "  4. cd ..\PsicoCare-Front-main" -ForegroundColor White
    Write-Host "  5. npm start" -ForegroundColor White
    exit 1
}

Write-Host ""
Write-Host "🚀 Executando testes..." -ForegroundColor Green
Write-Host ""

# Perguntar quais testes executar
Write-Host ""
Write-Host "Selecione os testes a executar:" -ForegroundColor Yellow
Write-Host "  1. Todos os testes (COMPLETO)" -ForegroundColor Cyan
Write-Host "  2. Apenas testes de Login" -ForegroundColor Cyan
Write-Host "  3. Apenas testes de API" -ForegroundColor Cyan
Write-Host "  4. Testes de UI (Login, Cadastro, etc)" -ForegroundColor Cyan
Write-Host "  5. Testes de Funcionalidades (Agendamentos, Psicólogos, etc)" -ForegroundColor Cyan
Write-Host "  6. Testes baseados nas TELAS REAIS (RECOMENDADO)" -ForegroundColor Green
Write-Host ""
$opcao = Read-Host "Digite o número da opção (1-6)"

$testFiles = @()

switch ($opcao) {
    "1" {
        Write-Host "📋 Executando TODOS os testes..." -ForegroundColor Green
        $testFiles = @(
            "test_login.robot",
            "test_cadastro.robot",
            "test_agendamentos.robot",
            "test_agendamentos_real.robot",
            "test_psicologos.robot",
            "test_psicologos_real.robot",
            "test_avaliacoes.robot",
            "test_acompanhamentos.robot",
            "test_acompanhamento_real.robot",
            "test_perfil.robot",
            "test_perfil_real.robot",
            "test_admin.robot",
            "test_solicitacoes.robot",
            "test_fluxo_completo.robot",
            "test_dashboard_real.robot",
            "test_emergencias_real.robot",
            "test_api.robot"
        )
    }
    "2" {
        $testFiles = @("test_login.robot")
    }
    "3" {
        $testFiles = @("test_api.robot")
    }
    "4" {
        $testFiles = @(
            "test_login.robot",
            "test_cadastro.robot",
            "test_perfil.robot"
        )
    }
    "5" {
        $testFiles = @(
            "test_dashboard_real.robot",
            "test_agendamentos.robot",
            "test_agendamentos_real.robot",
            "test_psicologos.robot",
            "test_psicologos_real.robot",
            "test_avaliacoes.robot",
            "test_acompanhamentos.robot",
            "test_acompanhamento_real.robot",
            "test_perfil_real.robot",
            "test_emergencias_real.robot",
            "test_admin.robot",
            "test_solicitacoes.robot"
        )
    }
    "6" {
        Write-Host "📱 Executando testes baseados nas TELAS REAIS..." -ForegroundColor Green
        $testFiles = @(
            "test_dashboard_real.robot",
            "test_agendamentos_real.robot",
            "test_psicologos_real.robot",
            "test_perfil_real.robot",
            "test_emergencias_real.robot",
            "test_acompanhamento_real.robot"
        )
    }
    default {
        Write-Host "❌ Opção inválida! Executando todos os testes..." -ForegroundColor Red
        $testFiles = @("test_*.robot")
    }
}

# Executar testes selecionados
foreach ($testFile in $testFiles) {
    if (Test-Path $testFile) {
        Write-Host ""
        Write-Host "📄 Executando: $testFile" -ForegroundColor Yellow
        robot --outputdir ../test-results/robotframework `
              --loglevel INFO `
              --variable URL_FRONTEND:http://localhost:8081 `
              --variable URL_API:http://localhost:3333 `
              $testFile
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "📊 RELATÓRIO GERADO" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
$reportPath = Resolve-Path "..\test-results\robotframework\report.html"
Write-Host "   $reportPath" -ForegroundColor Green
Write-Host ""

# Tentar abrir o relatório
if (Test-Path $reportPath) {
    Start-Process $reportPath
    Write-Host "✅ Relatório aberto no navegador!" -ForegroundColor Green
}

# Perguntar se deseja enviar por email
Write-Host ""
Write-Host "📧 Deseja enviar o relatório por email?" -ForegroundColor Yellow
$enviarEmail = Read-Host "Digite 's' para enviar ou Enter para pular"

if ($enviarEmail -eq "s" -or $enviarEmail -eq "S") {
    Write-Host ""
    Write-Host "📧 Configurando envio de email..." -ForegroundColor Yellow
    
    # Verificar se tem senha configurada
    $emailPassword = $env:EMAIL_PASSWORD
    if (-not $emailPassword) {
        Write-Host "⚠️ Variável EMAIL_PASSWORD não encontrada!" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "💡 Para enviar email, você precisa:" -ForegroundColor Cyan
        Write-Host "   1. Criar uma App Password no Gmail" -ForegroundColor White
        Write-Host "   2. Configurar a variável de ambiente:" -ForegroundColor White
        Write-Host "      \$env:EMAIL_PASSWORD = 'sua_app_password'" -ForegroundColor White
        Write-Host ""
        Write-Host "📖 Ou digite a App Password agora (não será salva):" -ForegroundColor Yellow
        $emailPassword = Read-Host "App Password do Gmail" -AsSecureString
        $emailPassword = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($emailPassword))
    }
    
    if ($emailPassword) {
        $logPath = Resolve-Path "..\test-results\robotframework\log.html" -ErrorAction SilentlyContinue
        $outputPath = Resolve-Path "..\test-results\robotframework\output.xml" -ErrorAction SilentlyContinue
        
        $scriptPath = Join-Path $PSScriptRoot "resources\email_config.py"
        if (Test-Path $scriptPath) {
            Write-Host "📤 Enviando email para victor.ghion2@gmail.com..." -ForegroundColor Yellow
            
            $args = @(
                $reportPath.FullName
                if ($logPath) { $logPath.FullName } else { $null }
                if ($outputPath) { $outputPath.FullName } else { $null }
                $emailPassword
            )
            $args = $args | Where-Object { $_ -ne $null }
            
            python $scriptPath $args
        } else {
            Write-Host "❌ Script de email não encontrado: $scriptPath" -ForegroundColor Red
        }
    } else {
        Write-Host "❌ Senha não fornecida. Email não enviado." -ForegroundColor Red
    }
}

