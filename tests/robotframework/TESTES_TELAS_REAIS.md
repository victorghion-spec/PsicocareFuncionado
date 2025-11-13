# 🧪 Testes Baseados nas Telas Reais do PsicoCare

## ✅ Testes Criados Baseados nas Telas

Criamos **6 novos arquivos de teste** especificamente baseados nas telas reais do app que você mostrou!

### 📁 Arquivos de Teste Criados

1. **`test_dashboard_real.robot`** - 12 testes
   - ✅ Dashboard completo
   - ✅ Mensagem "Olá, Miguel!"
   - ✅ Cards de estatísticas
   - ✅ Próximo agendamento vazio
   - ✅ Último acompanhamento vazio
   - ✅ Ações rápidas

2. **`test_agendamentos_real.robot`** - 8 testes
   - ✅ Tela de agendamentos
   - ✅ Mensagem "Nenhum psicólogo vinculado encontrado"
   - ✅ Botão "Ir para Psicólogos"
   - ✅ Botão "Recarregar"
   - ✅ Mensagem "Nenhum agendamento encontrado"

3. **`test_psicologos_real.robot`** - 5 testes
   - ✅ Tela de psicólogos
   - ✅ Mensagem "Nenhum psicólogo disponível no momento"
   - ✅ Título "Psicólogos disponíveis"
   - ✅ Navegação via tab e ações rápidas

4. **`test_perfil_real.robot`** - 9 testes
   - ✅ Tela de perfil
   - ✅ Nome "Miguel"
   - ✅ Email "miguel@gmail.com"
   - ✅ Botão "Editar Perfil"
   - ✅ Botão "Sair"
   - ✅ Logout via perfil

5. **`test_emergencias_real.robot`** - 7 testes
   - ✅ Tela de emergências
   - ✅ Título "Emergência Psicológica"
   - ✅ Descrição sobre CVV
   - ✅ Botão "Ligar para 188"
   - ✅ Navegação via tab e ações rápidas

6. **`test_acompanhamento_real.robot`** - 14 testes
   - ✅ Tela de acompanhamento diário
   - ✅ Seção "Observações do dia"
   - ✅ Campo de texto com placeholder
   - ✅ Seção "Qualidade do sono" (botões 1-5)
   - ✅ Seção "Estado emocional" (Estável, Ansioso, Triste, Irritado, Outro)
   - ✅ Botão "Salvar registro"
   - ✅ Mensagem "Sem registros ainda"

**Total: ~55 testes baseados nas telas reais!** 🎉

## 🎯 O Que Cada Teste Valida

### Dashboard (`test_dashboard_real.robot`)

✅ **TC1001** - Verificar Dashboard Após Login
✅ **TC1002** - Verificar Mensagem "Olá, Miguel!"
✅ **TC1003** - Verificar Data Do Dia
✅ **TC1004** - Verificar Cards De Estatísticas
✅ **TC1005** - Verificar Próximo Agendamento Vazio
✅ **TC1006** - Verificar Botão "Agendar consulta"
✅ **TC1007** - Verificar Último Acompanhamento Vazio
✅ **TC1008** - Verificar Botão "Criar acompanhamento"
✅ **TC1009** - Verificar Seção "Ações Rápidas"
✅ **TC1010** - Verificar Botões De Ações Rápidas
✅ **TC1011** - Clicar Em Ações Rápidas Agendamentos
✅ **TC1012** - Clicar Em Ações Rápidas Psicólogos

### Agendamentos (`test_agendamentos_real.robot`)

✅ **TC2001** - Verificar Tela De Agendamentos
✅ **TC2002** - Verificar Mensagem "Nenhum psicólogo vinculado encontrado"
✅ **TC2003** - Verificar Botão "Ir para Psicólogos"
✅ **TC2004** - Verificar Botão "Recarregar"
✅ **TC2005** - Verificar Seção "Meus Agendamentos"
✅ **TC2006** - Verificar Mensagem "Nenhum agendamento encontrado"
✅ **TC2007** - Verificar Seção "Novo Agendamento"
✅ **TC2008** - Verificar Navegação Para Agendamentos Via Tab

### Psicólogos (`test_psicologos_real.robot`)

✅ **TC3001** - Verificar Tela De Psicólogos
✅ **TC3002** - Verificar Mensagem "Nenhum psicólogo disponível no momento"
✅ **TC3003** - Verificar Título "Psicólogos disponíveis"
✅ **TC3004** - Verificar Navegação Para Psicólogos Via Tab
✅ **TC3005** - Verificar Navegação Para Psicólogos Via Ações Rápidas

### Perfil (`test_perfil_real.robot`)

✅ **TC6001** - Verificar Tela De Perfil
✅ **TC6002** - Verificar Nome "Miguel"
✅ **TC6003** - Verificar Email "miguel@gmail.com"
✅ **TC6004** - Verificar Botão "Editar Perfil"
✅ **TC6005** - Clicar Em Editar Perfil
✅ **TC6006** - Verificar Botão "Sair"
✅ **TC6007** - Testar Logout Via Perfil
✅ **TC6008** - Verificar Navegação Para Perfil Via Tab
✅ **TC6009** - Verificar Ícone De Perfil

### Emergências (`test_emergencias_real.robot`)

✅ **TC7001** - Verificar Tela De Emergências
✅ **TC7002** - Verificar Título "Emergência Psicológica"
✅ **TC7003** - Verificar Descrição De Emergência
✅ **TC7004** - Verificar Botão "Ligar para 188"
✅ **TC7005** - Clicar Em Botão "Ligar para 188"
✅ **TC7006** - Verificar Navegação Para Emergências Via Tab
✅ **TC7007** - Verificar Navegação Para Emergências Via Ações Rápidas

### Acompanhamento (`test_acompanhamento_real.robot`)

✅ **TC8001** - Verificar Tela De Acompanhamento Diário
✅ **TC8002** - Verificar Seção "Observações do dia"
✅ **TC8003** - Verificar Campo De Texto Observações
✅ **TC8004** - Preencher Observações Do Dia
✅ **TC8005** - Verificar Seção "Qualidade do sono"
✅ **TC8006** - Verificar Botões De Qualidade Do Sono (1-5)
✅ **TC8007** - Selecionar Qualidade Do Sono
✅ **TC8008** - Verificar Seção "Estado emocional"
✅ **TC8009** - Verificar Botões De Estado Emocional
✅ **TC8010** - Selecionar Estado Emocional "Ansioso"
✅ **TC8011** - Verificar Botão "Salvar registro"
✅ **TC8012** - Criar Acompanhamento Completo
✅ **TC8013** - Verificar Mensagem "Sem registros ainda"
✅ **TC8014** - Verificar Navegação Para Acompanhamentos Via Dashboard

## 🚀 Como Executar

### Executar Todos os Testes das Telas Reais

**PowerShell:**
```powershell
cd C:\PsicoCare_novo\tests\robotframework
.\run_tests.ps1
# Escolha opção 6
```

**Git Bash:**
```bash
cd /c/PsicoCare_novo/tests/robotframework
./run_tests.sh
# Escolha opção 6
```

### Executar Teste Específico

```bash
robot test_dashboard_real.robot
robot test_agendamentos_real.robot
robot test_perfil_real.robot
robot test_emergencias_real.robot
robot test_acompanhamento_real.robot
```

### Executar por Tags

```bash
# Apenas testes do Miguel
robot --include miguel test_*_real.robot

# Apenas testes smoke
robot --include smoke test_*_real.robot

# Apenas testes de dashboard
robot --include dashboard test_dashboard_real.robot
```

## 📊 Cobertura Completa

### Telas Validadas

✅ **Dashboard (Início)**
- ✅ Mensagem de boas-vindas "Olá, Miguel!"
- ✅ Data atual
- ✅ Cards de estatísticas
- ✅ Próximo agendamento (vazio)
- ✅ Último acompanhamento (vazio)
- ✅ Ações rápidas

✅ **Agendamentos**
- ✅ Título e subtítulo
- ✅ Mensagem sem psicólogo vinculado
- ✅ Botão "Ir para Psicólogos"
- ✅ Botão "Recarregar"
- ✅ Seção "Meus Agendamentos"
- ✅ Mensagem de nenhum agendamento

✅ **Psicólogos**
- ✅ Título "Psicólogos disponíveis"
- ✅ Mensagem de nenhum psicólogo disponível
- ✅ Navegação via tab
- ✅ Navegação via ações rápidas

✅ **Perfil**
- ✅ Nome: "Miguel"
- ✅ Email: "miguel@gmail.com"
- ✅ Botão "Editar Perfil"
- ✅ Botão "Sair"
- ✅ Logout funcional

✅ **Emergências**
- ✅ Título "Emergência Psicológica"
- ✅ Descrição sobre CVV
- ✅ Botão "Ligar para 188"
- ✅ Navegação via tab e ações rápidas

✅ **Acompanhamento Diário**
- ✅ Título e subtítulo
- ✅ Campo "Observações do dia"
- ✅ Botões de qualidade do sono (1-5)
- ✅ Botões de estado emocional
- ✅ Botão "Salvar registro"
- ✅ Mensagem "Sem registros ainda"

## 🎯 Elementos Validados

### Textos Específicos
- ✅ "Olá, Miguel!"
- ✅ "miguel@gmail.com"
- ✅ "Nenhum psicólogo vinculado encontrado"
- ✅ "Para agendar uma consulta, você precisa solicitar um atendimento"
- ✅ "Nenhum psicólogo disponível no momento"
- ✅ "Nenhum agendamento encontrado"
- ✅ "Sem registros ainda"
- ✅ "Emergência Psicológica"
- ✅ "Ligar para 188"

### Botões Específicos
- ✅ "Ir para Psicólogos"
- ✅ "Recarregar"
- ✅ "Agendar consulta"
- ✅ "Criar acompanhamento"
- ✅ "Editar Perfil"
- ✅ "Sair"
- ✅ "Salvar registro"
- ✅ "Ligar para 188"

### Seções Validadas
- ✅ "Próximo Agendamento"
- ✅ "Último Acompanhamento"
- ✅ "Ações Rápidas"
- ✅ "Novo Agendamento"
- ✅ "Meus Agendamentos"
- ✅ "Observações do dia"
- ✅ "Qualidade do sono"
- ✅ "Estado emocional"

## ✅ Resultados Esperados

Após executar os testes, você terá:

1. **Screenshots** de cada tela testada
2. **Relatório HTML** completo
3. **Logs detalhados** de cada teste
4. **Email automático** (se configurado) com os resultados

## 📧 Envio por Email

Após executar, o sistema perguntará se deseja enviar por email para **victor.ghion2@gmail.com**!

---

**Agora você tem testes baseados nas telas REAIS do seu app!** 🎉

