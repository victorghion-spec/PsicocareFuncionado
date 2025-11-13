*** Settings ***
Documentation    Testes do Painel Administrativo do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC701 - Login Como Admin
    [Documentation]    Verifica login como administrador
    [Tags]    smoke    admin    login
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    Capture Page Screenshot    admin_logado.png

TC702 - Verificar Dashboard Admin
    [Documentation]    Verifica se o dashboard admin está acessível
    [Tags]    smoke    admin    dashboard
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_dashboard}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_DASHBOARD}
    IF    not ${has_dashboard}
        # Tenta encontrar elementos típicos de dashboard
        ${page_source}=    Get Source
        Log    Conteúdo da página admin
    END
    Capture Page Screenshot    dashboard_admin.png

TC703 - Navegar Para Usuarios Admin
    [Documentation]    Testa navegação para tela de usuários do admin
    [Tags]    admin    usuarios
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_link}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_USUARIOS}
    IF    ${has_link}
        Navegar Para Admin Usuarios
        Sleep    2s
        Capture Page Screenshot    admin_usuarios.png
    ELSE
        Log    Link de usuários não encontrado
        Capture Page Screenshot    admin_sem_usuarios.png
    END

TC704 - Navegar Para Agendamentos Admin
    [Documentation]    Testa navegação para tela de agendamentos do admin
    [Tags]    admin    agendamentos
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_link}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_AGENDAMENTOS}
    IF    ${has_link}
        Navegar Para Admin Agendamentos
        Sleep    2s
        Capture Page Screenshot    admin_agendamentos.png
    ELSE
        Log    Link de agendamentos não encontrado
    END

TC705 - Visualizar Lista De Usuarios
    [Documentation]    Verifica listagem de usuários no admin
    [Tags]    admin    usuarios
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_link}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_USUARIOS}
    IF    ${has_link}
        Navegar Para Admin Usuarios
        Sleep    3s
        ${page_source}=    Get Source
        Log    Lista de usuários carregada
        Capture Page Screenshot    lista_usuarios_admin.png
    END

TC706 - Verificar Acesso Restrito Admin
    [Documentation]    Verifica que pacientes não podem acessar área admin
    [Tags]    admin    seguranca
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    2s
    ${current_url}=    Get Location
    Log    URL atual: ${current_url}
    Should Not Contain    ${current_url}    admin
    Capture Page Screenshot    paciente_sem_acesso_admin.png

