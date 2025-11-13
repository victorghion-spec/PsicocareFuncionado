# 📊 COBERTURA COMPLETA DE TESTES - PsicoCare

## ✅ Resumo da Cobertura

Foram criados **11 arquivos de teste** cobrindo todas as funcionalidades principais do PsicoCare!

### 📁 Arquivos de Teste Criados

| Arquivo | Funcionalidade | Testes | Tags |
|---------|---------------|--------|------|
| `test_login.robot` | Login e Autenticação | 12 testes | smoke, login, ui, negative, logout |
| `test_cadastro.robot` | Cadastro de Usuários | 7 testes | smoke, cadastro, paciente, psicologo, negative |
| `test_agendamentos.robot` | Agendamentos | 6 testes | smoke, agendamentos, paciente, psicologo |
| `test_psicologos.robot` | Busca e Listagem Psicólogos | 6 testes | smoke, psicologos, busca, solicitacao |
| `test_avaliacoes.robot` | Avaliações | 5 testes | smoke, avaliacoes |
| `test_acompanhamentos.robot` | Acompanhamentos Diários | 6 testes | smoke, acompanhamentos, paciente, psicologo |
| `test_perfil.robot` | Perfil do Usuário | 6 testes | smoke, perfil, edicao, psicologo, admin, logout |
| `test_admin.robot` | Painel Administrativo | 6 testes | smoke, admin, dashboard, usuarios, agendamentos, seguranca |
| `test_solicitacoes.robot` | Solicitações (Psicólogo) | 4 testes | smoke, solicitacoes, psicologo |
| `test_fluxo_completo.robot` | Fluxos End-to-End | 6 testes | smoke, e2e, fluxo_completo |
| `test_api.robot` | Testes de API | 17 testes | smoke, api, login, psicologos, agendamentos, acompanhamentos, seguranca |

**Total: 81 testes automatizados!** 🎉

## 📋 Detalhamento por Funcionalidade

### 1️⃣ Login e Autenticação (`test_login.robot`)
- ✅ Verificação da tela de login
- ✅ Login como paciente (Miguel, Ana)
- ✅ Login como psicólogo (Top, 2)
- ✅ Login como administrador
- ✅ Testes negativos (credenciais inválidas, campos vazios)
- ✅ Verificação de logout
- ✅ Verificação de redirecionamento por tipo de usuário

**12 testes | Tags: smoke, login, ui, negative, logout**

### 2️⃣ Cadastro (`test_cadastro.robot`)
- ✅ Verificação da tela de cadastro
- ✅ Cadastro de paciente válido
- ✅ Cadastro de psicólogo válido
- ✅ Testes negativos (email inválido, senha fraca, campos vazios, email duplicado)

**7 testes | Tags: smoke, cadastro, paciente, psicologo, negative**

### 3️⃣ Agendamentos (`test_agendamentos.robot`)
- ✅ Verificação da tela de agendamentos
- ✅ Listagem de agendamentos
- ✅ Criação de novo agendamento
- ✅ Visualização como psicólogo
- ✅ Verificação de agendamentos futuros
- ✅ Cancelamento de agendamento

**6 testes | Tags: smoke, agendamentos, paciente, psicologo**

### 4️⃣ Psicólogos (`test_psicologos.robot`)
- ✅ Verificação da tela de psicólogos
- ✅ Listagem de todos os psicólogos
- ✅ Busca por especialidade
- ✅ Visualização de detalhes
- ✅ Solicitação de atendimento
- ✅ Verificação de disponibilidade

**6 testes | Tags: smoke, psicologos, busca, solicitacao**

### 5️⃣ Avaliações (`test_avaliacoes.robot`)
- ✅ Verificação da tela de avaliações
- ✅ Listagem de avaliações
- ✅ Criação de nova avaliação
- ✅ Avaliação com nota mínima
- ✅ Avaliação sem comentário

**5 testes | Tags: smoke, avaliacoes**

### 6️⃣ Acompanhamentos (`test_acompanhamentos.robot`)
- ✅ Verificação da tela de acompanhamentos
- ✅ Listagem de acompanhamentos
- ✅ Criação de novo acompanhamento
- ✅ Acompanhamento apenas com texto
- ✅ Acompanhamento completo (texto, sono, humor)
- ✅ Visualização como psicólogo

**6 testes | Tags: smoke, acompanhamentos, paciente, psicologo**

### 7️⃣ Perfil (`test_perfil.robot`)
- ✅ Verificação da tela de perfil
- ✅ Visualização de dados do perfil
- ✅ Edição de perfil
- ✅ Perfil como psicólogo
- ✅ Perfil como admin
- ✅ Logout a partir do perfil

**6 testes | Tags: smoke, perfil, edicao, psicologo, admin, logout**

### 8️⃣ Painel Admin (`test_admin.robot`)
- ✅ Login como admin
- ✅ Verificação do dashboard admin
- ✅ Navegação para usuários
- ✅ Navegação para agendamentos
- ✅ Visualização de lista de usuários
- ✅ Verificação de acesso restrito

**6 testes | Tags: smoke, admin, dashboard, usuarios, agendamentos, seguranca**

### 9️⃣ Solicitações (`test_solicitacoes.robot`)
- ✅ Verificação da tela de solicitações (psicólogo)
- ✅ Listagem de solicitações pendentes
- ✅ Aceitar solicitação
- ✅ Recusar solicitação

**4 testes | Tags: smoke, solicitacoes, psicologo**

### 🔟 Fluxos End-to-End (`test_fluxo_completo.robot`)
- ✅ Fluxo completo de paciente novo (cadastro → login → busca → solicita)
- ✅ Fluxo completo de agendamento
- ✅ Fluxo completo de acompanhamento
- ✅ Fluxo psicólogo gerenciar paciente
- ✅ Fluxo avaliação após consulta
- ✅ Fluxo admin gerenciar sistema

**6 testes | Tags: smoke, e2e, fluxo_completo**

### 1️⃣1️⃣ API Completa (`test_api.robot`)
- ✅ Verificação de API online
- ✅ Login via API (paciente, psicólogo, admin)
- ✅ Testes negativos de login
- ✅ Listagem pública de psicólogos
- ✅ Listagem de agendamentos com token
- ✅ Listagem de acompanhamentos com token
- ✅ Criação de acompanhamento via API
- ✅ Listagem de pacientes do psicólogo
- ✅ Listagem de solicitações pendentes
- ✅ Testes de segurança (token inválido, sem token)

**17 testes | Tags: smoke, api, login, psicologos, agendamentos, acompanhamentos, seguranca**

## 🎯 Cobertura por Tipo de Usuário

### 👤 Paciente
- ✅ Login
- ✅ Cadastro
- ✅ Buscar psicólogos
- ✅ Solicitar atendimento
- ✅ Agendamentos
- ✅ Acompanhamentos
- ✅ Avaliações
- ✅ Perfil

### 👨‍⚕️ Psicólogo
- ✅ Login
- ✅ Ver solicitações
- ✅ Aceitar/Recusar solicitações
- ✅ Ver pacientes
- ✅ Ver agendamentos
- ✅ Ver acompanhamentos dos pacientes
- ✅ Perfil

### 👨‍💼 Administrador
- ✅ Login
- ✅ Dashboard
- ✅ Gerenciar usuários
- ✅ Gerenciar agendamentos
- ✅ Perfil

## 🧪 Tipos de Testes

### ✅ Testes Funcionais
- Testes de UI (interface)
- Testes de fluxo completo (E2E)
- Testes de API
- Testes de integração

### ✅ Testes Negativos
- Credenciais inválidas
- Campos vazios
- Emails inválidos
- Senhas fracas
- Tokens inválidos
- Acesso não autorizado

### ✅ Testes de Segurança
- Verificação de tokens
- Acesso restrito (pacientes não podem acessar admin)
- Requisições sem autenticação

## 📊 Estatísticas

- **Total de Arquivos de Teste:** 11
- **Total de Testes:** 81
- **Testes Smoke (Críticos):** ~40
- **Testes Negativos:** ~15
- **Testes de API:** 17
- **Testes E2E:** 6

## 🚀 Como Executar

### Executar Todos os Testes
```powershell
cd C:\PsicoCare_novo\tests\robotframework
.\run_tests.ps1
# Escolha opção 1
```

### Executar por Categoria
```powershell
.\run_tests.ps1
# Escolha opção 2-5
```

### Executar Teste Específico
```bash
robot test_login.robot
robot test_api.robot
```

### Executar por Tags
```bash
# Apenas testes críticos (smoke)
robot --include smoke test_*.robot

# Apenas testes de login
robot --include login test_*.robot

# Apenas testes de API
robot --include api test_api.robot
```

## 📈 Relatórios

Após executar os testes, relatórios HTML são gerados em:
```
C:\PsicoCare_novo\tests\test-results\robotframework\report.html
```

O script `run_tests.ps1` abre automaticamente no navegador!

## ✅ Cobertura Completa!

Agora você tem uma **cobertura completa de testes** para o PsicoCare, cobrindo:

- ✅ Todas as funcionalidades principais
- ✅ Todos os tipos de usuário
- ✅ Testes de UI e API
- ✅ Testes positivos e negativos
- ✅ Testes de segurança
- ✅ Fluxos end-to-end completos

**Total: 81 testes automatizados!** 🎉

---

**Última atualização:** 13/11/2025

