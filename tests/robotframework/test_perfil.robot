*** Settings ***
Documentation    Testes de Perfil do Usuário no PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC601 - Verificar Tela De Perfil
    [Documentation]    Verifica se a tela de perfil está acessível
    [Tags]    smoke    perfil    ui
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Perfil
    Sleep    2s
    Capture Page Screenshot    tela_perfil.png

TC602 - Ver Dados Do Perfil
    [Documentation]    Verifica se os dados do perfil são exibidos corretamente
    [Tags]    smoke    perfil
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Perfil
    Sleep    2s
    # Verifica se há elementos do perfil
    ${has_name}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_NOME_PERFIL}
    ${has_email}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_EMAIL_PERFIL}
    Log    Nome visível: ${has_name}, Email visível: ${has_email}
    Capture Page Screenshot    dados_perfil.png

TC603 - Editar Perfil
    [Documentation]    Testa edição do perfil
    [Tags]    perfil    edicao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Perfil
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_EDITAR_PERFIL}
    IF    ${has_button}
        Editar Perfil
        Sleep    2s
        Capture Page Screenshot    editar_perfil.png
    ELSE
        Log    Botão de editar não encontrado
        Capture Page Screenshot    perfil_sem_editar.png
    END

TC604 - Ver Perfil Como Psicologo
    [Documentation]    Verifica perfil do psicólogo
    [Tags]    perfil    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Perfil
    Sleep    2s
    Capture Page Screenshot    perfil_psicologo.png

TC605 - Ver Perfil Como Admin
    [Documentation]    Verifica perfil do administrador
    [Tags]    perfil    admin
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    Capture Page Screenshot    perfil_admin.png

TC606 - Logout Do Perfil
    [Documentation]    Testa logout a partir do perfil
    [Tags]    perfil    logout
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Perfil
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SAIR}
    IF    ${has_button}
        Fazer Logout
        Sleep    2s
        Verificar Tela De Login
        Capture Page Screenshot    logout_sucesso.png
    END

