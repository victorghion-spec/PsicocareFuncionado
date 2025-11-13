# 🚀 INSTALAÇÃO RÁPIDA - PsicoCare Automation

## ⚡ Início Rápido (5 minutos)

### 1️⃣ Instalar Dependências

```powershell
cd C:\PsicoCare_novo\tests\robotframework
pip install -r requirements.txt
```

### 2️⃣ Configurar Banco de Dados

1. **Inicie o MySQL** (XAMPP → Start MySQL)

2. **Importe o banco de dados:**

   **Opção A - Via phpMyAdmin:**
   - Acesse: http://localhost/phpmyadmin
   - Crie banco: `psicocare`
   - Clique em "Importar"
   - Selecione: `C:\PsicoCare_novo\tests\database\psicocare.sql`
   - Clique em "Executar"

   **Opção B - Via Linha de Comando:**
   ```powershell
   mysql -u root < C:\PsicoCare_novo\tests\database\psicocare.sql
   ```

### 3️⃣ Verificar .env da API

O arquivo `.env` já foi criado em:
`C:\PsicoCare_novo\PsicoCare-API-main\.env`

Verifique se contém:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=psicocare
JWT_SECRET=supersecret
JWT_EXPIRES_IN=1d
PORT=3333
```

### 4️⃣ Iniciar Aplicação

**Método 1 - Script Automático (RECOMENDADO):**
```powershell
cd C:\PsicoCare_novo\tests
.\start_all.ps1
```

**Método 2 - Manual:**

**Terminal 1 - API:**
```powershell
cd C:\PsicoCare_novo\PsicoCare-API-main
npm install
npm run dev
```

**Terminal 2 - Frontend:**
```powershell
cd C:\PsicoCare_novo\PsicoCare-Front-main
npm install
npm start
```

Aguarde até ver:
- ✅ API: `Servidor rodando na porta 3333`
- ✅ Frontend: Abre automaticamente no navegador em `http://localhost:8081`

### 5️⃣ Executar Testes

```powershell
cd C:\PsicoCare_novo\tests\robotframework
.\run_tests.ps1
```

Quando perguntar se o app está rodando, digite: **`s`** e Enter

O relatório será aberto automaticamente no navegador! 🎉

## 📊 O Que Esperar

### ✅ Testes de UI (Interface)
- Verificação da tela de login
- Login como paciente (Miguel, Ana)
- Login como psicólogo
- Login como administrador

### ✅ Testes de API
- Verificação se API está online
- Login via API para todos os tipos de usuário
- Validação de tokens

### 📈 Relatório HTML
Após executar, abra:
`C:\PsicoCare_novo\tests\test-results\robotframework\report.html`

## 🔑 Credenciais de Teste

### Pacientes
- **Miguel**: `miguel@gmail.com` / `senha123`
- **Ana**: `ana@gmail.com` / `senha123`

### Psicólogos
- **Psicologo Top**: `psico@gmail.com` / `senha123`
- **Psico3**: `psico2@gmail.com` / `senha123`

### Admin
- **Admin**: `admin@psicocare.com` / `admin123`

> ⚠️ **NOTA:** As senhas acima são as originais antes do hash. Se você alterou as senhas no banco, ajuste em `config.robot`.

## 🐛 Problemas Comuns

### ❌ "Robot Framework não encontrado"
```powershell
pip install -r requirements.txt
```

### ❌ "MySQL não está rodando"
- Abra o XAMPP Control Panel
- Clique em "Start" no MySQL
- Ou use MySQL Workbench

### ❌ "API não responde"
1. Verifique se MySQL está rodando
2. Verifique o arquivo `.env` da API
3. Tente acessar: http://localhost:3333

### ❌ "Frontend não carrega"
1. Verifique se está na porta 8081
2. Tente acessar: http://localhost:8081
3. Verifique o console do Expo

### ❌ "Testes falhando"
1. Verifique se o app está realmente rodando
2. Aumente os timeouts em `config.robot`
3. Verifique os screenshots gerados em `test-results`

## 📝 Próximos Passos

1. ✅ Execute os testes básicos
2. 📝 Leia o `README.md` completo
3. 🔧 Customize os testes para suas necessidades
4. 📊 Analise os relatórios gerados
5. 🚀 Adicione mais testes conforme necessário

## 🎯 Comandos Úteis

### Executar apenas testes smoke (críticos):
```powershell
robot --include smoke test_login.robot
```

### Executar apenas testes de API:
```powershell
robot --include api test_api.robot
```

### Executar teste específico:
```powershell
robot --test "TC001 - Verificar Tela De Login" test_login.robot
```

### Ver logs detalhados:
```powershell
robot --loglevel DEBUG test_login.robot
```

## 📚 Documentação Completa

Veja `README.md` para documentação completa e exemplos avançados.

---

**🎉 Tudo pronto! Agora você pode executar os testes!**

