#!/bin/bash
# Script Bash para executar testes Robot Framework
# Uso: ./run_tests.sh

echo "========================================"
echo "  🧪 EXECUTANDO TESTES PSICOCARE"
echo "========================================"
echo ""

# Verificar se o Robot Framework está instalado
if ! command -v robot &> /dev/null; then
    echo "❌ Robot Framework não encontrado!"
    echo "   Instalando dependências..."
    pip install -r requirements.txt
fi

echo ""
echo "Verificando se o app está rodando..."
echo "  Frontend: http://localhost:8081"
echo "  API: http://localhost:3333"
echo ""

# Perguntar se o app está rodando
read -p "O app está rodando? (s/n): " resposta
if [ "$resposta" != "s" ] && [ "$resposta" != "S" ]; then
    echo "❌ Inicie o app primeiro!"
    echo ""
    echo "Comandos para iniciar:"
    echo "  1. Inicie o MySQL (XAMPP)"
    echo "  2. cd ../PsicoCare-API-main"
    echo "  3. npm run dev"
    echo "  4. cd ../PsicoCare-Front-main"
    echo "  5. npm start"
    exit 1
fi

echo ""
echo "🚀 Executando testes..."
echo ""

# Executar testes UI
if [ -f "test_login.robot" ]; then
    echo "📱 Executando testes de UI..."
    robot --outputdir ../test-results/robotframework \
          --loglevel INFO \
          --variable URL_FRONTEND:http://localhost:8081 \
          test_login.robot
fi

# Executar testes de API
if [ -f "test_api.robot" ]; then
    echo ""
    echo "🔌 Executando testes de API..."
    robot --outputdir ../test-results/robotframework \
          --loglevel INFO \
          --variable URL_API:http://localhost:3333 \
          test_api.robot
fi

echo ""
echo "========================================"
echo "📊 RELATÓRIO GERADO"
echo "========================================"
REPORT_PATH="../test-results/robotframework/report.html"
echo "   $REPORT_PATH"
echo ""

# Tentar abrir o relatório (Linux/Mac)
if [ -f "$REPORT_PATH" ]; then
    if command -v xdg-open &> /dev/null; then
        xdg-open "$REPORT_PATH"
    elif command -v open &> /dev/null; then
        open "$REPORT_PATH"
    fi
    echo "✅ Relatório gerado!"
fi

# Perguntar se deseja enviar por email
echo ""
echo "📧 Deseja enviar o relatório por email? (s/n)"
read -p "Digite 's' para enviar ou Enter para pular: " enviar_email

if [ "$enviar_email" = "s" ] || [ "$enviar_email" = "S" ]; then
    echo ""
    echo "📧 Configurando envio de email..."
    
    # Verificar se tem senha configurada
    if [ -z "$EMAIL_PASSWORD" ]; then
        echo "⚠️ Variável EMAIL_PASSWORD não encontrada!"
        echo ""
        echo "💡 Para enviar email, você precisa:"
        echo "   1. Criar uma App Password no Gmail"
        echo "   2. Configurar a variável de ambiente:"
        echo "      export EMAIL_PASSWORD='sua_app_password'"
        echo ""
        echo "📖 Ou digite a App Password agora:"
        read -s -p "App Password do Gmail: " email_password
        echo ""
        EMAIL_PASSWORD="$email_password"
    fi
    
    if [ -n "$EMAIL_PASSWORD" ]; then
        LOG_PATH="../test-results/robotframework/log.html"
        OUTPUT_PATH="../test-results/robotframework/output.xml"
        
        SCRIPT_PATH="resources/email_config.py"
        if [ -f "$SCRIPT_PATH" ]; then
            echo "📤 Enviando email para victor.ghion2@gmail.com..."
            python "$SCRIPT_PATH" "$REPORT_PATH" "$LOG_PATH" "$OUTPUT_PATH" "$EMAIL_PASSWORD"
        else
            echo "❌ Script de email não encontrado: $SCRIPT_PATH"
        fi
    else
        echo "❌ Senha não fornecida. Email não enviado."
    fi
fi

