*** Settings ***
Documentation    Testes Completos de API do PsicoCare
Resource         resources/keywords.robot
Library          Collections

Test Setup       Criar Sessao API

*** Test Cases ***
# ===== TESTES DE CONECTIVIDADE =====
API001 - Verificar API Online
    [Documentation]    Verifica se a API está respondendo
    [Tags]    api    smoke    conectividade
    ${status}=    Verificar API Online
    Should Be True    ${status} in [200, 404, 405]    API não está respondendo

# ===== TESTES DE LOGIN =====
API002 - Login Via API Paciente Miguel
    [Documentation]    Testa login via API como paciente Miguel
    [Tags]    api    smoke    login    paciente
    ${token}=    Testar API Login    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}    paciente
    Should Not Be Empty    ${token}
    Log    Token recebido: ${token[:20]}...

API003 - Login Via API Paciente Ana
    [Documentation]    Testa login via API como paciente Ana
    [Tags]    api    login    paciente
    ${token}=    Testar API Login    ${EMAIL_PACIENTE_ANA}    ${SENHA_PACIENTE_ANA}    paciente
    Should Not Be Empty    ${token}

API004 - Login Via API Psicologo Top
    [Documentation]    Testa login via API como psicólogo
    [Tags]    api    smoke    login    psicologo
    ${token}=    Testar API Login    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}    psicologo
    Should Not Be Empty    ${token}

API005 - Login Via API Psicologo 2
    [Documentation]    Testa login via API como segundo psicólogo
    [Tags]    api    login    psicologo
    ${token}=    Testar API Login    ${EMAIL_PSICOLOGO_2}    ${SENHA_PSICOLOGO_2}    psicologo
    Should Not Be Empty    ${token}

API006 - Login Via API Admin
    [Documentation]    Testa login via API como administrador
    [Tags]    api    smoke    login    admin
    ${token}=    Testar API Login    ${EMAIL_ADMIN}    ${SENHA_ADMIN}    admin
    Should Not Be Empty    ${token}

API007 - Login Via API Com Credenciais Invalidas
    [Documentation]    Testa login via API com credenciais inválidas (deve retornar erro)
    [Tags]    api    negative    login
    Run Keyword And Expect Error    *    Testar API Login    email@invalido.com    senha_errada    paciente

API008 - Login Via API Com Email Invalido
    [Documentation]    Testa login com email inválido
    [Tags]    api    negative    login
    Run Keyword And Expect Error    *    Testar API Login    email_invalido    ${SENHA_PACIENTE_MIGUEL}    paciente

API009 - Login Via API Com Senha Errada
    [Documentation]    Testa login com senha errada
    [Tags]    api    negative    login
    Run Keyword And Expect Error    *    Testar API Login    ${EMAIL_PACIENTE_MIGUEL}    senha_errada    paciente

# ===== TESTES DE ENDPOINTS =====
API010 - Listar Psicologos Publicos
    [Documentation]    Testa endpoint de listagem pública de psicólogos
    [Tags]    api    smoke    psicologos
    ${response}=    Fazer Requisicao API    GET    /psicologos/public
    Should Be Equal As Numbers    ${response.status_code}    200
    Should Not Be Empty    ${response.json()}
    Log    Psicólogos encontrados: ${response.json().__len__()}

API011 - Listar Agendamentos Com Token
    [Documentation]    Testa listagem de agendamentos com autenticação
    [Tags]    api    smoke    agendamentos
    ${token}=    Testar API Login    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}    paciente
    ${response}=    Fazer Requisicao API    GET    /agendamentos    token=${token}
    Should Be Equal As Numbers    ${response.status_code}    200
    Log    Agendamentos encontrados: ${response.json().__len__()}

API012 - Listar Acompanhamentos Com Token
    [Documentation]    Testa listagem de acompanhamentos com autenticação
    [Tags]    api    acompanhamentos
    ${token}=    Testar API Login    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}    paciente
    ${response}=    Fazer Requisicao API    GET    /acompanhamentos    token=${token}
    Should Be Equal As Numbers    ${response.status_code}    200

API013 - Criar Acompanhamento Via API
    [Documentation]    Testa criação de acompanhamento via API
    [Tags]    api    smoke    acompanhamentos
    ${token}=    Testar API Login    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}    paciente
    ${body}=    Create Dictionary    texto=Teste via API    qualidade_sono=4    humor=Feliz
    ${response}=    Fazer Requisicao API    POST    /acompanhamentos    body=${body}    token=${token}
    Should Be Equal As Numbers    ${response.status_code}    200
    Log    Acompanhamento criado: ${response.json()}

API014 - Listar Pacientes Psicologo
    [Documentation]    Testa listagem de pacientes do psicólogo
    [Tags]    api    psicologo    pacientes
    ${token}=    Testar API Login    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}    psicologo
    ${response}=    Fazer Requisicao API    GET    /psicologos/vinculados    token=${token}
    Should Be Equal As Numbers    ${response.status_code}    200
    Log    Pacientes vinculados encontrados

API015 - Listar Solicitacoes Psicologo
    [Documentation]    Testa listagem de solicitações pendentes do psicólogo
    [Tags]    api    psicologo    solicitacoes
    ${token}=    Testar API Login    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}    psicologo
    ${response}=    Fazer Requisicao API    GET    /psicologos/solicitacoes/pendentes    token=${token}
    Should Be Equal As Numbers    ${response.status_code}    200
    Log    Solicitações pendentes: ${response.json().__len__()}

API016 - Verificar Token Invalido
    [Documentation]    Testa requisição com token inválido (deve retornar erro)
    [Tags]    api    negative    seguranca
    ${response}=    Fazer Requisicao API    GET    /agendamentos    token=token_invalido
    Should Not Be Equal As Numbers    ${response.status_code}    200

API017 - Verificar Requisicao Sem Token
    [Documentation]    Testa requisição protegida sem token (deve retornar erro)
    [Tags]    api    negative    seguranca
    ${response}=    Fazer Requisicao API    GET    /agendamentos
    Should Not Be Equal As Numbers    ${response.status_code}    200

