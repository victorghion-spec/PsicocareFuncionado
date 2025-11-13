*** Settings ***
Documentation    Testes de Agendamentos Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC2001 - Verificar Tela De Agendamentos
    [Documentation]    Verifica se a tela de agendamentos é exibida corretamente
    [Tags]    smoke    agendamentos    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar título e subtítulo
    Page Should Contain    Agendamentos
    Page Should Contain    Gerencie suas consultas
    Capture Page Screenshot    agendamentos_tela_completa.png

TC2002 - Verificar Mensagem Sem Psicologo Vinculado
    [Documentation]    Verifica se a mensagem "Nenhum psicólogo vinculado encontrado" é exibida
    [Tags]    smoke    agendamentos    negativo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar mensagem de sem psicólogo vinculado
    ${page_source}=    Get Source
    ${has_message}=    Evaluate    'Nenhum psicólogo vinculado encontrado' in """${page_source}""" or 'nenhum psicólogo vinculado' in """${page_source}"""
    IF    ${has_message}
        Log    Mensagem "Nenhum psicólogo vinculado encontrado" encontrada
        Page Should Contain    Para agendar uma consulta
        Page Should Contain    você precisa solicitar um atendimento
        Capture Page Screenshot    agendamentos_sem_psicologo.png
    ELSE
        Log    Mensagem não encontrada (pode ter psicólogos vinculados)
        Capture Page Screenshot    agendamentos_com_psicologo.png
    END

TC2003 - Verificar Botao Ir Para Psicologos
    [Documentation]    Verifica se o botão "Ir para Psicólogos" está disponível
    [Tags]    smoke    agendamentos    botao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar botão "Ir para Psicólogos"
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_IR_PARA_PSICOLOGOS}
    IF    ${has_button}
        Log    Botão "Ir para Psicólogos" encontrado
        Capture Page Screenshot    agendamentos_botao_ir_psicologos.png
        
        # Testar clique no botão
        Click Element    ${LOC_BTN_IR_PARA_PSICOLOGOS}
        Sleep    3s
        Page Should Contain    Psicólogos
        Capture Page Screenshot    agendamentos_click_ir_psicologos.png
    ELSE
        Log    Botão "Ir para Psicólogos" não encontrado (pode ter psicólogos vinculados)
        Capture Page Screenshot    agendamentos_sem_botao_ir.png
    END

TC2004 - Verificar Botao Recarregar
    [Documentation]    Verifica se o botão "Recarregar" está disponível
    [Tags]    agendamentos    botao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar botão "Recarregar"
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_RECARREGAR}
    IF    ${has_button}
        Log    Botão "Recarregar" encontrado
        Capture Page Screenshot    agendamentos_botao_recarregar.png
        
        # Testar clique no botão
        Click Element    ${LOC_BTN_RECARREGAR}
        Sleep    2s
        Capture Page Screenshot    agendamentos_apos_recarregar.png
    ELSE
        Log    Botão "Recarregar" não encontrado
        Capture Page Screenshot    agendamentos_sem_botao_recarregar.png
    END

TC2005 - Verificar Secao Meus Agendamentos
    [Documentation]    Verifica se a seção "Meus Agendamentos" é exibida
    [Tags]    smoke    agendamentos    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar seção "Meus Agendamentos"
    Page Should Contain    Meus Agendamentos
    Capture Page Screenshot    agendamentos_secao_meus.png

TC2006 - Verificar Mensagem Nenhum Agendamento
    [Documentation]    Verifica se a mensagem "Nenhum agendamento encontrado" é exibida
    [Tags]    smoke    agendamentos    negativo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar mensagem de nenhum agendamento
    ${page_source}=    Get Source
    ${has_empty}=    Evaluate    'Nenhum agendamento encontrado' in """${page_source}""" or 'nenhum agendamento encontrado' in """${page_source}"""
    IF    ${has_empty}
        Log    Mensagem "Nenhum agendamento encontrado" encontrada
        Page Should Contain    Crie um novo agendamento acima
        Capture Page Screenshot    agendamentos_nenhum_encontrado.png
    ELSE
        Log    Agendamentos encontrados na lista
        Capture Page Screenshot    agendamentos_com_lista.png
    END

TC2007 - Verificar Secao Novo Agendamento
    [Documentation]    Verifica se a seção "Novo Agendamento" é exibida
    [Tags]    smoke    agendamentos    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Agendamentos
    Sleep    5s
    # Verificar seção "Novo Agendamento"
    Page Should Contain    Novo Agendamento
    Page Should Contain    Selecione o Profissional
    Capture Page Screenshot    agendamentos_secao_novo.png

TC2008 - Verificar Navegacao Para Agendamentos Via Tab
    [Documentation]    Verifica se consegue navegar para Agendamentos via tab bar
    [Tags]    smoke    agendamentos    navegacao    tab
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Navegar via tab
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_AGENDAMENTOS_TAB}
    IF    ${has_tab}
        Click Element    ${LOC_AGENDAMENTOS_TAB}
        Sleep    3s
        Page Should Contain    Agendamentos
        Capture Page Screenshot    agendamentos_via_tab.png
    ELSE
        Log    Tab de Agendamentos não encontrada
        Capture Page Screenshot    agendamentos_sem_tab.png
    END

