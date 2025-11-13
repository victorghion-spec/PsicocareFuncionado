# 📧 Configurar Envio de Relatórios por Email

## ✅ Configuração Automática

O sistema já está configurado para enviar relatórios para: **victor.ghion2@gmail.com**

## 🔑 Como Funciona

Quando você executar os testes, o sistema vai perguntar se deseja enviar o relatório por email. Se você escolher "s", ele enviará automaticamente!

## 🔐 Configurar App Password do Gmail

O Gmail requer uma **App Password** para enviar emails via SMTP.

### 📋 Passo a Passo:

1. **Acesse sua Conta Google:**
   - Vá em: https://myaccount.google.com/
   - Clique em **Segurança**

2. **Ative a Verificação em 2 Etapas:**
   - Se ainda não ativou, ative primeiro
   - É obrigatório para criar App Password

3. **Criar App Password:**
   - Em **Segurança**, procure por **App passwords** (Senhas de app)
   - Ou acesse: https://myaccount.google.com/apppasswords
   - Selecione **Aplicativo**: Outro (nome personalizado)
   - Digite: **PsicoCare Tests**
   - Clique em **Gerar**
   - **COPIE A SENHA** (só aparece uma vez!)

4. **Configurar no Sistema:**

   **Windows PowerShell:**
   ```powershell
   $env:EMAIL_PASSWORD = 'sua_app_password_aqui'
   ```
   
   **Git Bash:**
   ```bash
   export EMAIL_PASSWORD='sua_app_password_aqui'
   ```
   
   **Para tornar permanente (PowerShell):**
   ```powershell
   [System.Environment]::SetEnvironmentVariable('EMAIL_PASSWORD', 'sua_app_password_aqui', 'User')
   ```
   
   **Para tornar permanente (Git Bash/Bash):**
   Adicione ao arquivo `~/.bashrc` ou `~/.bash_profile`:
   ```bash
   export EMAIL_PASSWORD='sua_app_password_aqui'
   ```

## 🚀 Como Usar

### Opção 1: Durante a Execução

Quando executar `.\run_tests.ps1` ou `./run_tests.sh`, o sistema vai perguntar:

```
📧 Deseja enviar o relatório por email?
Digite 's' para enviar ou Enter para pular: s
```

Se você escolher "s", ele vai:
- ✅ Usar a App Password (se configurada)
- ✅ OU pedir para digitar agora (não será salva)
- ✅ Enviar o relatório para **victor.ghion2@gmail.com**

### Opção 2: Manualmente

Depois de executar os testes:

**PowerShell:**
```powershell
cd C:\PsicoCare_novo\tests\robotframework
python resources/email_config.py ../test-results/robotframework/report.html ../test-results/robotframework/log.html ../test-results/robotframework/output.xml "sua_app_password"
```

**Git Bash:**
```bash
cd /c/PsicoCare_novo/tests/robotframework
python resources/email_config.py ../test-results/robotframework/report.html ../test-results/robotframework/log.html ../test-results/robotframework/output.xml "sua_app_password"
```

## 📊 O Que Vai Ser Enviado

O email vai conter:

1. **report.html** - Relatório HTML completo com:
   - Resumo dos testes
   - Detalhes de cada teste
   - Screenshots (se houver)
   - Estatísticas

2. **log.html** - Log detalhado (se disponível)

3. **output.xml** - Dados XML dos testes (se disponível)

## 📧 Exemplo de Email

```
De: victor.ghion2@gmail.com
Para: victor.ghion2@gmail.com
Assunto: [PsicoCare] Relatório de Testes - 13/11/2025 20:55:30

📊 Relatório de Testes Automatizados - PsicoCare
Data e Hora: 13/11/2025 20:55:30

Os relatórios de teste estão anexados a este email.

Arquivos anexados:
• 📄 report.html - Relatório HTML completo
• 📋 log.html - Log detalhado
• 📦 output.xml - Dados XML dos testes
```

## ✅ Verificar se Funcionou

Após executar os testes e escolher enviar email:

1. ✅ Verifique o console - deve aparecer: "✅ Email enviado com sucesso!"
2. ✅ Verifique sua caixa de entrada: **victor.ghion2@gmail.com**
3. ✅ Verifique a pasta Spam (caso não apareça na caixa de entrada)

## 🔧 Troubleshooting

### ❌ "Senha do email não fornecida"

**Solução:**
- Configure a variável `EMAIL_PASSWORD`
- OU digite a App Password quando pedir

### ❌ "Erro ao enviar email: [Errno 11001] getaddrinfo failed"

**Solução:**
- Verifique sua conexão com a internet
- Verifique se o firewall não está bloqueando a porta 587

### ❌ "Erro ao enviar email: [535, b'5.7.8 Username and Password not accepted']"

**Solução:**
- Verifique se está usando a **App Password** (não a senha normal)
- Verifique se a App Password está correta
- Verifique se a verificação em 2 etapas está ativada

### ❌ Email não chegou

**Solução:**
- Verifique a pasta Spam
- Verifique se o email está correto: **victor.ghion2@gmail.com**
- Verifique os logs no console

## 📝 Notas Importantes

1. ⚠️ A **App Password** é diferente da sua senha normal do Gmail
2. 🔒 A App Password só aparece uma vez - anote bem!
3. 📧 O email é enviado de e para: **victor.ghion2@gmail.com**
4. 📊 Os relatórios são anexados automaticamente

---

**Agora você receberá os relatórios de teste por email automaticamente!** 🎉

