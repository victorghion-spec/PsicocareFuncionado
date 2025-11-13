# 🚀 Guia Completo - Executar Tudo o PsicoCare

## ✅ Passo 1: Frontend INSTALADO ✅

Você já instalou as dependências do frontend!

## 📋 Próximos Passos:

### 1️⃣ Iniciar Frontend

**No Git Bash (Terminal 1):**
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm start
```

Aguarde até ver:
- Expo DevTools aberto no navegador
- URL: `http://localhost:8081` (ou similar)

### 2️⃣ Iniciar API

**No Git Bash (Terminal 2 - NOVA JANELA):**
```bash
cd /c/PsicoCare_novo/PsicoCare-API-main
npm install  # Se ainda não instalou
npm run dev
```

Aguarde até ver:
- `Servidor rodando na porta 3333`

### 3️⃣ Verificar Banco de Dados

**Antes de iniciar a API:**
1. Abra o **XAMPP Control Panel**
2. Clique em **Start** no **MySQL**
3. Importe o banco:
   - Acesse: http://localhost/phpmyadmin
   - Crie banco: `psicocare`
   - Importe: `C:\PsicoCare_novo\tests\database\psicocare.sql`

OU via linha de comando:
```bash
mysql -u root < /c/PsicoCare_novo/tests/database/psicocare.sql
```

### 4️⃣ Verificar .env da API

Verifique se existe:
`C:\PsicoCare_novo\PsicoCare-API-main\.env`

Com conteúdo:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=psicocare
JWT_SECRET=supersecret
JWT_EXPIRES_IN=1d
PORT=3333
```

### 5️⃣ Executar Testes

**No Git Bash (Terminal 3 - NOVA JANELA):**

Primeiro, instalar dependências dos testes:
```bash
cd /c/PsicoCare_novo/tests/robotframework
pip install -r requirements.txt
```

Depois, executar testes:
```bash
./run_tests.sh
```

OU se preferir escolher quais testes executar:
```powershell
# No PowerShell
cd C:\PsicoCare_novo\tests\robotframework
.\run_tests.ps1
```

## 🎯 Ordem Recomendada:

1. ✅ **Frontend instalado** (já feito!)
2. 🔄 **Iniciar MySQL** (XAMPP)
3. 🔄 **Importar banco** (phpMyAdmin ou mysql)
4. 🔄 **Verificar .env da API**
5. 🔄 **Iniciar API** (`npm run dev`)
6. 🔄 **Iniciar Frontend** (`npm start`)
7. 🔄 **Instalar dependências dos testes** (`pip install -r requirements.txt`)
8. 🔄 **Executar testes** (`./run_tests.sh` ou `.\run_tests.ps1`)

## ⚠️ Verificações Importantes:

### Antes de rodar os testes, verifique:

✅ Frontend está rodando em: http://localhost:8081
✅ API está rodando em: http://localhost:3333
✅ MySQL está rodando (XAMPP)
✅ Banco de dados importado
✅ .env da API configurado

### Testar manualmente:

1. **Testar Frontend:**
   - Acesse: http://localhost:8081
   - Deve abrir a tela de login

2. **Testar API:**
   - Acesse: http://localhost:3333
   - Deve retornar algo (mesmo que erro 404, significa que está rodando)

## 📊 Quando os testes rodarem:

Os testes vão:
- ✅ Abrir o Chrome automaticamente
- ✅ Acessar http://localhost:8081
- ✅ Executar todos os testes
- ✅ Gerar relatório HTML em: `tests/test-results/robotframework/report.html`
- ✅ Tirar screenshots de cada teste

## 🐛 Problemas Comuns:

### ❌ "API não responde"
- Verifique se MySQL está rodando
- Verifique se .env está correto
- Verifique se porta 3333 está livre

### ❌ "Frontend não carrega"
- Verifique se porta 8081 está livre
- Veja o console do Expo para erros

### ❌ "Testes não encontram elementos"
- Verifique se o frontend está realmente rodando
- Aumente os timeouts em `config.robot`

---

**Agora você tem tudo pronto! Só iniciar a API e executar os testes!** 🎉

