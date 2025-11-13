# 🔧 Comandos Corretos para Git Bash

## ⚠️ Problema: Sintaxe de Caminhos

No **Git Bash**, os caminhos do Windows precisam ser convertidos:

### ❌ Errado (Windows PowerShell)
```powershell
cd C:\PsicoCare_novo\PsicoCare-Front-main
```

### ✅ Correto (Git Bash)
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
```

## 📋 Comandos Corretos para Git Bash

### 1️⃣ Navegar para o Frontend
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
```

### 2️⃣ Instalar Dependências do Frontend
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm install
```

### 3️⃣ Iniciar Frontend
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm start
```

### 4️⃣ Navegar para a API
```bash
cd /c/PsicoCare_novo/PsicoCare-API-main
```

### 5️⃣ Instalar e Iniciar API
```bash
cd /c/PsicoCare_novo/PsicoCare-API-main
npm install  # Se necessário
npm run dev
```

### 6️⃣ Navegar para Testes
```bash
cd /c/PsicoCare_novo/tests/robotframework
```

### 7️⃣ Executar Testes (Git Bash)
```bash
cd /c/PsicoCare_novo/tests/robotframework
./run_tests.sh
```

## 🔄 Conversão de Caminhos

| Windows PowerShell | Git Bash |
|-------------------|----------|
| `C:\PsicoCare_novo\` | `/c/PsicoCare_novo/` |
| `C:\Users\victo\` | `/c/Users/victo/` |
| `C:\Windows\` | `/c/Windows/` |

## 💡 Dicas

1. **Use barras normais `/`** no Git Bash (não `\`)
2. **Use `/c/`** para o disco C:
3. **Use `pwd`** para ver onde você está
4. **Use `ls`** para listar arquivos (não `dir`)

## ✅ Sequência Completa

### Terminal 1 - Frontend
```bash
cd /c/PsicoCare_novo/PsicoCare-Front-main
npm install
npm start
```

### Terminal 2 - API
```bash
cd /c/PsicoCare_novo/PsicoCare-API-main
npm install  # Se necessário
npm run dev
```

### Terminal 3 - Testes
```bash
cd /c/PsicoCare_novo/tests/robotframework
pip install -r requirements.txt  # Se necessário
./run_tests.sh
```

## 🐛 Problemas Comuns

### ❌ "No such file or directory"
**Solução:** Verifique se está usando `/c/` e barras normais `/`

### ❌ "package.json not found"
**Solução:** Verifique se está no diretório correto com `pwd` e `ls`

### ❌ "npm: command not found"
**Solução:** Instale o Node.js ou verifique o PATH

---

**Agora você sabe como usar Git Bash corretamente!** ✅

