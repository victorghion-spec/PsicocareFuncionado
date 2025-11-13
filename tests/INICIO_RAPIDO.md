# 🚀 INÍCIO RÁPIDO - Resolver Problema do npm

## ❌ Problema: "npm não pode ser carregado"

O PowerShell está bloqueando a execução de scripts. Vamos resolver:

### 🔧 Solução 1: Permitir Scripts (RECOMENDADO)

**No PowerShell (como Administrador):**

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Depois, tente novamente:
```powershell
cd C:\PsicoCare_novo\PsicoCare-Front-main
npm install
```

### 🔧 Solução 2: Usar Git Bash

Se você está usando Git Bash, execute:

```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm install
```

### 🔧 Solução 3: Usar CMD

No Prompt de Comando (CMD):

```cmd
cd C:\PsicoCare_novo\PsicoCare-Front-main
npm install
```

### 🔧 Solução 4: Usar npx

```powershell
cd C:\PsicoCare_novo\PsicoCare-Front-main
npx expo install
npx expo start
```

## ✅ Depois de Instalar as Dependências

### 1. Iniciar Frontend

**Git Bash:**
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm start
```

**PowerShell (após resolver execução):**
```powershell
cd C:\PsicoCare_novo\PsicoCare-Front-main
npm start
```

### 2. Iniciar API

**Terminal 2:**
```bash
cd /c/PsicoCare_novo/PsicoCare-API-main
npm install  # Se ainda não instalou
npm run dev
```

### 3. Executar Testes

**Terminal 3:**
```powershell
cd C:\PsicoCare_novo\tests\robotframework
pip install -r requirements.txt  # Se ainda não instalou
.\run_tests.ps1
```

## 📋 Checklist Rápido

- [ ] Resolver problema do PowerShell (Solução 1)
- [ ] Instalar dependências do Frontend (`npm install`)
- [ ] Instalar dependências da API (se necessário)
- [ ] Iniciar MySQL (XAMPP)
- [ ] Importar banco de dados (`tests/database/psicocare.sql`)
- [ ] Verificar `.env` da API (`PsicoCare-API-main/.env`)
- [ ] Iniciar API (`npm run dev`)
- [ ] Iniciar Frontend (`npm start`)
- [ ] Instalar dependências dos testes (`pip install -r requirements.txt`)
- [ ] Executar testes (`.\run_tests.ps1`)

---

**Pronto! Agora você tem 81 testes automatizados esperando!** 🎉

