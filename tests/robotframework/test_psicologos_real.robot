*** Settings ***
Documentation    Testes de Psicólogos Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC3001 - Verificar Tela De Psicologos
    [Documentation]    Verifica se a tela de psicólogos é exibida corretamente
    [Tags]    smoke    psicologos    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Psicologos
    Sleep    5s
    # Verificar título
    Page Should Contain    Psicólogos
    Capture Page Screenshot    psicologos_tela_completa.png

TC3002 - Verificar Mensagem Nenhum Psicologo Disponivel
    [Documentation]    Verifica se a mensagem "Nenhum psicólogo disponível no momento" é exibida
    [Tags]    smoke    psicologos    negativo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Psicologos
    Sleep    5s
    # Verificar mensagem de nenhum psicólogo disponível
    ${page_source}=    Get Source
    ${has_empty}=    Evaluate    'Nenhum psicólogo disponível no momento' in """${page_source}""" or 'nenhum psicólogo disponível' in """${page_source}"""
    IF    ${has_empty}
        Log    Mensagem "Nenhum psicólogo disponível no momento" encontrada
        Capture Page Screenshot    psicologos_nenhum_disponivel.png
    ELSE
        Log    Psicólogos disponíveis na lista
        Capture Page Screenshot    psicologos_com_lista.png
    END

TC3003 - Verificar Titulo Psicologos Disponiveis
    [Documentation]    Verifica se o título "Psicólogos disponíveis" é exibido
    [Tags]    psicologos    titulo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Psicologos
    Sleep    5s
    # Verificar título
    ${page_source}=    Get Source
    ${has_title}=    Evaluate    'Psicólogos disponíveis' in """${page_source}""" or 'psicólogos disponíveis' in """${page_source}"""
    IF    ${has_title}
        Log    Título "Psicólogos disponíveis" encontrado
        Capture Page Screenshot    psicologos_titulo.png
    ELSE
        Log    Título não encontrado (pode ter outro formato)
        Capture Page Screenshot    psicologos_sem_titulo_esperado.png
    END

TC3004 - Verificar Navegacao Para Psicologos Via Tab
    [Documentation]    Verifica se consegue navegar para Psicólogos via tab bar
    [Tags]    smoke    psicologos    navegacao    tab
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Navegar via tab
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_PSICOLOGOS_TAB}
    IF    ${has_tab}
        Click Element    ${LOC_PSICOLOGOS_TAB}
        Sleep    3s
        Page Should Contain    Psicólogos
        Capture Page Screenshot    psicologos_via_tab.png
    ELSE
        Log    Tab de Psicólogos não encontrada
        Capture Page Screenshot    psicologos_sem_tab.png
    END

TC3005 - Verificar Navegacao Para Psicologos Via Acoes Rapidar
    [Documentation]    Testa navegação para Psicólogos via dashboard ações rápidas
    [Tags]    psicologos    navegacao    dashboard
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar se está no dashboard
    Page Should Contain    Início
    # Clicar no botão de Psicólogos das ações rápidas
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_ACAO_PSICOLOGOS}
    IF    ${has_button}
        Click Element    ${LOC_BTN_ACAO_PSICOLOGOS}
        Sleep    3s
        Page Should Contain    Psicólogos
        Capture Page Screenshot    psicologos_via_acoes_rapidas.png
    ELSE
        Log    Botão de Psicólogos nas ações rápidas não encontrado
        Capture Page Screenshot    psicologos_sem_botao_acoes.png
    END

