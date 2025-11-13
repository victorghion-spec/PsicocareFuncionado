# 🧪 Automação de Testes PsicoCare

Este diretório contém a estrutura completa de testes automatizados para o PsicoCare usando Robot Framework.

## 📁 Estrutura de Diretórios

```
tests/
├── robotframework/          # Testes Robot Framework
│   ├── resources/           # Keywords reutilizáveis
│   ├── config.robot         # Configurações globais
│   ├── locators.robot       # Locators dos elementos
│   ├── test_login.robot     # Testes de login
│   ├── test_api.robot       # Testes de API
│   ├── requirements.txt     # Dependências Python
│   └── run_tests.ps1        # Script para executar testes (Windows)
├── database/                # Scripts de banco de dados
│   └── psicocare.sql        # Dump completo do banco
├── test-results/            # Resultados dos testes
│   ├── robotframework/      # Relatórios Robot Framework
│   └── postman/             # Resultados Postman (futuro)
└── docs/                    # Documentação adicional
```

## 🚀 Início Rápido

### 1. Instalar Dependências

```powershell
cd tests\robotframework
pip install -r requirements.txt
```

### 2. Configurar Banco de Dados

1. Inicie o MySQL (XAMPP ou MySQL Workbench)
2. Importe o banco:

```bash
mysql -u root < tests\database\psicocare.sql
```

OU via phpMyAdmin:
- Acesse http://localhost/phpmyadmin
- Crie um banco chamado `psicocare`
- Importe o arquivo `tests\database\psicocare.sql`

### 3. Configurar .env da API

O arquivo `.env` já está criado em `PsicoCare-API-main\.env`:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=psicocare
JWT_SECRET=supersecret
JWT_EXPIRES_IN=1d
PORT=3333
```

### 4. Iniciar Aplicação

**Opção 1: Script Automático (Windows)**
```powershell
cd tests
.\start_all.ps1
```

**Opção 2: Manual**

Terminal 1 - API:
```powershell
cd PsicoCare-API-main
npm install
npm run dev
```

Terminal 2 - Frontend:
```powershell
cd PsicoCare-Front-main
npm install
npm start
```

### 5. Executar Testes

**Windows:**
```powershell
cd tests\robotframework
.\run_tests.ps1
```

**Linux/Mac:**
```bash
cd tests/robotframework
chmod +x run_tests.sh
./run_tests.sh
```

## 🧪 Tipos de Testes

### Testes de UI (Interface)

- ✅ Verificação da tela de login
- ✅ Login como paciente (Miguel, Ana)
- ✅ Login como psicólogo
- ✅ Login como administrador
- ✅ Teste de credenciais inválidas

**Arquivo:** `test_login.robot`

**Tags disponíveis:**
- `smoke` - Testes críticos
- `ui` - Testes de interface
- `login` - Testes de login
- `paciente` - Testes como paciente
- `psicologo` - Testes como psicólogo
- `admin` - Testes como admin

### Testes de API

- ✅ Verificação de API online
- ✅ Login via API (todos os tipos de usuário)
- ✅ Validação de tokens
- ✅ Teste de credenciais inválidas

**Arquivo:** `test_api.robot`

**Tags disponíveis:**
- `api` - Testes de API
- `smoke` - Testes críticos
- `negative` - Testes negativos

## 📊 Executar Testes Específicos

### Por tags:

```bash
robot --include smoke test_login.robot
robot --include api test_api.robot
robot --include paciente test_login.robot
```

### Teste único:

```bash
robot --test "TC001 - Verificar Tela De Login" test_login.robot
```

## 📈 Visualizar Relatórios

Após executar os testes, os relatórios são gerados em:

```
tests/test-results/robotframework/report.html
```

O script `run_tests.ps1` abre automaticamente no navegador.

## 🔑 Credenciais de Teste

Baseadas nos dados do banco de dados:

### Pacientes
- **Miguel**: miguel@gmail.com / senha123
- **Ana**: ana@gmail.com / senha123

### Psicólogos
- **Psicologo Top**: psico@gmail.com / senha123
- **Psico3**: psico2@gmail.com / senha123

### Administrador
- **Admin**: admin@psicocare.com / admin123

> **Nota:** As senhas acima são as senhas originais antes do hash. Se as senhas no banco foram alteradas, você precisará ajustar no arquivo `config.robot`.

## 🛠️ Configuração

### URLs

As URLs podem ser configuradas no arquivo `config.robot`:

```robot
${URL_FRONTEND}    http://localhost:8081
${URL_API}         http://localhost:3333
```

Ou via linha de comando:

```bash
robot --variable URL_FRONTEND:http://localhost:3000 test_login.robot
```

### Timeouts

Os timeouts podem ser ajustados em `config.robot`:

```robot
${TIMEOUT_MEDIO}       10s
${TIMEOUT_LONGO}       30s
${TIMEOUT_MUITO_LONGO} 60s
```

## 📝 Adicionar Novos Testes

### 1. Criar novo arquivo de teste:

```robot
*** Settings ***
Documentation    Descrição dos testes
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
Meu Novo Teste
    [Documentation]    Descrição do teste
    [Tags]    minha_tag
    # Seus passos aqui
```

### 2. Adicionar novas keywords em `resources/keywords.robot`

### 3. Adicionar novos locators em `locators.robot`

## 🐛 Troubleshooting

### Erro: "Chrome não encontrado"
- Instale o Chrome ou configure o Selenium para usar outro navegador
- Baixe o ChromeDriver e adicione ao PATH

### Erro: "API não responde"
- Verifique se a API está rodando na porta 3333
- Verifique se o MySQL está rodando
- Verifique o arquivo `.env` da API

### Erro: "Frontend não carrega"
- Verifique se o frontend está rodando na porta 8081
- Verifique se o Expo está funcionando
- Tente acessar manualmente http://localhost:8081

### Testes falhando por timeout
- Aumente os timeouts em `config.robot`
- Verifique se o app está realmente rodando
- Verifique a conexão de internet

## 📚 Recursos Adicionais

- [Documentação Robot Framework](https://robotframework.org/)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/SeleniumLibrary.html)
- [RequestsLibrary Documentation](https://github.com/MarketSquare/robotframework-requests)

## 📧 Contato

Para dúvidas ou problemas, abra uma issue no repositório.

---

**Última atualização:** 13/11/2025

