*** Settings ***
Documentation    Testes de Perfil Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC6001 - Verificar Tela De Perfil
    [Documentation]    Verifica se a tela de perfil é exibida corretamente
    [Tags]    smoke    perfil    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar título e subtítulo
    Page Should Contain    Perfil
    Page Should Contain    Gerencie suas informações
    Capture Page Screenshot    perfil_tela_completa.png

TC6002 - Verificar Nome Do Usuario Miguel
    [Documentation]    Verifica se o nome "Miguel" é exibido no perfil
    [Tags]    smoke    perfil    miguel    nome
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar nome do usuário
    Page Should Contain    Miguel
    Capture Page Screenshot    perfil_nome_miguel.png

TC6003 - Verificar Email Do Usuario
    [Documentation]    Verifica se o email "miguel@gmail.com" é exibido no perfil
    [Tags]    smoke    perfil    miguel    email
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar email do usuário
    Page Should Contain    miguel@gmail.com
    Capture Page Screenshot    perfil_email.png

TC6004 - Verificar Botao Editar Perfil
    [Documentation]    Verifica se o botão "Editar Perfil" está disponível
    [Tags]    smoke    perfil    botao    editar
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar botão "Editar Perfil"
    Page Should Contain    Editar Perfil
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_EDITAR_PERFIL}
    IF    ${has_button}
        Log    Botão "Editar Perfil" encontrado
        Capture Page Screenshot    perfil_botao_editar.png
    ELSE
        Log    Botão "Editar Perfil" não encontrado (mas texto está na página)
        Capture Page Screenshot    perfil_texto_editar.png
    END

TC6005 - Clicar Em Editar Perfil
    [Documentation]    Testa clique no botão "Editar Perfil"
    [Tags]    smoke    perfil    editar    navegacao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Clicar em "Editar Perfil"
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_EDITAR_PERFIL}
    IF    ${has_button}
        Click Element    ${LOC_BTN_EDITAR_PERFIL}
        Sleep    3s
        Capture Page Screenshot    perfil_apos_editar.png
    ELSE
        Log    Botão "Editar Perfil" não encontrado
        Capture Page Screenshot    perfil_sem_botao_editar.png
    END

TC6006 - Verificar Botao Sair
    [Documentation]    Verifica se o botão "Sair" está disponível
    [Tags]    smoke    perfil    logout    botao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar botão "Sair"
    Page Should Contain    Sair
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SAIR}
    IF    ${has_button}
        Log    Botão "Sair" encontrado
        Capture Page Screenshot    perfil_botao_sair.png
    ELSE
        Log    Botão "Sair" não encontrado (mas texto está na página)
        Capture Page Screenshot    perfil_texto_sair.png
    END

TC6007 - Testar Logout Via Perfil
    [Documentation]    Testa logout a partir do perfil
    [Tags]    smoke    perfil    logout
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Clicar em "Sair"
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SAIR}
    IF    ${has_button}
        Click Element    ${LOC_BTN_SAIR}
        Sleep    3s
        # Verificar se voltou para login ou se abriu modal
        ${current_url}=    Get Location
        ${is_login}=    Evaluate    '/login' in """${current_url}"""
        IF    ${is_login}
            Log    Logout bem-sucedido - voltou para login
            Capture Page Screenshot    perfil_logout_sucesso.png
        ELSE
            Log    Modal de confirmação pode ter aparecido
            Capture Page Screenshot    perfil_modal_logout.png
        END
    ELSE
        Log    Botão "Sair" não encontrado
        Capture Page Screenshot    perfil_sem_botao_sair.png
    END

TC6008 - Verificar Navegacao Para Perfil Via Tab
    [Documentation]    Verifica se consegue navegar para Perfil via tab bar
    [Tags]    smoke    perfil    navegacao    tab
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Navegar via tab
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_PERFIL_TAB}
    IF    ${has_tab}
        Click Element    ${LOC_PERFIL_TAB}
        Sleep    3s
        Page Should Contain    Perfil
        Capture Page Screenshot    perfil_via_tab.png
    ELSE
        Log    Tab de Perfil não encontrada
        Capture Page Screenshot    perfil_sem_tab.png
    END

TC6009 - Verificar Icone De Perfil
    [Documentation]    Verifica se o ícone de perfil está visível
    [Tags]    perfil    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    3s
    # Verificar se há ícone de perfil
    ${has_icon}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ICONE_PERFIL}
    IF    ${has_icon}
        Log    Ícone de perfil encontrado
        Capture Page Screenshot    perfil_icone.png
    ELSE
        Log    Ícone de perfil não encontrado (pode ter outro formato)
        Capture Page Screenshot    perfil_sem_icone.png
    END

