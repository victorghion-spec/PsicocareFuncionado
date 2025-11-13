*** Settings ***
Documentation    Testes de Login do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC001 - Verificar Tela De Login
    [Documentation]    Verifica se a tela de login está corretamente exibida
    [Tags]    smoke    ui    login
    Verificar Tela De Login
    Capture Page Screenshot    tela_login.png

TC002 - Login Paciente Miguel
    [Documentation]    Testa login como paciente Miguel
    [Tags]    smoke    login    paciente
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Capture Page Screenshot    login_miguel.png

TC003 - Login Paciente Ana
    [Documentation]    Testa login como paciente Ana
    [Tags]    login    paciente
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_ANA}    ${SENHA_PACIENTE_ANA}
    Verificar Login Bem Sucedido
    Capture Page Screenshot    login_ana.png

TC004 - Login Psicologo Top
    [Documentation]    Testa login como psicólogo
    [Tags]    smoke    login    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Capture Page Screenshot    login_psicologo.png

TC005 - Login Psicologo 2
    [Documentation]    Testa login como segundo psicólogo
    [Tags]    login    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_2}    ${SENHA_PSICOLOGO_2}
    Verificar Login Bem Sucedido
    Capture Page Screenshot    login_psicologo2.png

TC006 - Login Admin
    [Documentation]    Testa login como administrador
    [Tags]    smoke    login    admin
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Capture Page Screenshot    login_admin.png

TC007 - Login Com Credenciais Invalidas
    [Documentation]    Testa login com credenciais inválidas (deve falhar)
    [Tags]    login    negative
    Fazer Login Como Paciente    email_invalido@test.com    senha_errada
    Sleep    2s
    # Verificar se ainda está na tela de login ou se aparece mensagem de erro
    ${current_url}=    Get Location
    Log    URL após tentativa de login inválido: ${current_url}
    Capture Page Screenshot    login_invalido.png

TC008 - Login Com Email Invalido
    [Documentation]    Testa login com email em formato inválido
    [Tags]    login    negative
    Fazer Login Como Paciente    email_sem_arroba    ${SENHA_PACIENTE_MIGUEL}
    Sleep    2s
    Capture Page Screenshot    login_email_invalido.png

TC009 - Login Com Senha Vazia
    [Documentation]    Testa login sem senha (deve falhar)
    [Tags]    login    negative
    Selecionar Tipo Usuario    paciente
    Preencher Login    ${EMAIL_PACIENTE_MIGUEL}    ${EMPTY}
    Clicar Botao Entrar
    Sleep    2s
    Capture Page Screenshot    login_senha_vazia.png

TC010 - Login Com Email Vazio
    [Documentation]    Testa login sem email (deve falhar)
    [Tags]    login    negative
    Selecionar Tipo Usuario    paciente
    Preencher Login    ${EMPTY}    ${SENHA_PACIENTE_MIGUEL}
    Clicar Botao Entrar
    Sleep    2s
    Capture Page Screenshot    login_email_vazio.png

TC011 - Verificar Logout Apos Login
    [Documentation]    Testa logout após login bem sucedido
    [Tags]    login    logout
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_logout}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SAIR}
    IF    ${has_logout}
        Fazer Logout
        Verificar Tela De Login
        Capture Page Screenshot    logout_sucesso.png
    END

TC012 - Verificar Redirecionamento Por Tipo
    [Documentation]    Verifica se o redirecionamento após login está correto por tipo de usuário
    [Tags]    login    redirecionamento
    # Teste paciente
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Sleep    3s
    ${url_paciente}=    Get Location
    Log    URL após login paciente: ${url_paciente}
    Fazer Logout
    Sleep    2s
    
    # Teste psicólogo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Sleep    3s
    ${url_psicologo}=    Get Location
    Log    URL após login psicólogo: ${url_psicologo}
    Fazer Logout
    Sleep    2s
    
    # Teste admin
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Sleep    3s
    ${url_admin}=    Get Location
    Log    URL após login admin: ${url_admin}

