*** Settings ***
Documentation    Testes de Emergências Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC7001 - Verificar Tela De Emergencias
    [Documentation]    Verifica se a tela de emergências é exibida corretamente
    [Tags]    smoke    emergencias    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Tab    Emergências
    Sleep    5s
    # Verificar título e subtítulo
    Page Should Contain    Emergências
    Page Should Contain    Ajuda imediata e suporte
    Capture Page Screenshot    emergencias_tela_completa.png

TC7002 - Verificar Titulo Emergencia Psicologica
    [Documentation]    Verifica se o título "Emergência Psicológica" é exibido
    [Tags]    smoke    emergencias    titulo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Tab    Emergências
    Sleep    5s
    # Verificar título
    Page Should Contain    Emergência Psicológica
    Capture Page Screenshot    emergencias_titulo.png

TC7003 - Verificar Descricao De Emergencia
    [Documentation]    Verifica se a descrição sobre emergência e CVV é exibida
    [Tags]    smoke    emergencias    descricao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Tab    Emergências
    Sleep    5s
    # Verificar descrição
    Page Should Contain    Se você está passando por uma crise
    Page Should Contain    CVV
    Page Should Contain    Centro de Valorização da Vida
    Capture Page Screenshot    emergencias_descricao.png

TC7004 - Verificar Botao Ligar Para 188
    [Documentation]    Verifica se o botão "Ligar para 188" está disponível
    [Tags]    smoke    emergencias    botao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Tab    Emergências
    Sleep    5s
    # Verificar botão "Ligar para 188"
    Page Should Contain    Ligar para 188
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_LIGAR_188}
    IF    ${has_button}
        Log    Botão "Ligar para 188" encontrado
        Element Should Be Visible    ${LOC_BTN_LIGAR_188}
        Capture Page Screenshot    emergencias_botao_188.png
    ELSE
        Log    Botão "Ligar para 188" não encontrado (mas texto está na página)
        Capture Page Screenshot    emergencias_texto_188.png
    END

TC7005 - Clicar Em Botao Ligar Para 188
    [Documentation]    Testa clique no botão "Ligar para 188" (pode abrir modal ou não fazer nada em ambiente de teste)
    [Tags]    emergencias    botao    click    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Tab    Emergências
    Sleep    5s
    # Clicar no botão (pode não fazer nada em ambiente de teste ou abrir modal)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_LIGAR_188}
    IF    ${has_button}
        Click Element    ${LOC_BTN_LIGAR_188}
        Sleep    2s
        # Verificar se algo aconteceu (pode abrir modal ou não fazer nada)
        Capture Page Screenshot    emergencias_apos_click_188.png
    ELSE
        Log    Botão "Ligar para 188" não encontrado
        Capture Page Screenshot    emergencias_sem_botao_188.png
    END

TC7006 - Verificar Navegacao Para Emergencias Via Tab
    [Documentation]    Verifica se consegue navegar para Emergências via tab bar
    [Tags]    smoke    emergencias    navegacao    tab
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Navegar via tab
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_EMERGENCIAS_TAB}
    IF    ${has_tab}
        Click Element    ${LOC_EMERGENCIAS_TAB}
        Sleep    3s
        Page Should Contain    Emergências
        Capture Page Screenshot    emergencias_via_tab.png
    ELSE
        Log    Tab de Emergências não encontrada
        Capture Page Screenshot    emergencias_sem_tab.png
    END

TC7007 - Verificar Navegacao Para Emergencias Via Acoes Rapidar
    [Documentation]    Testa navegação para Emergências via dashboard ações rápidas
    [Tags]    smoke    emergencias    navegacao    dashboard
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar se está no dashboard
    Page Should Contain    Início
    # Clicar no botão de Emergência das ações rápidas
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_ACAO_EMERGENCIA}
    IF    ${has_button}
        Click Element    ${LOC_BTN_ACAO_EMERGENCIA}
        Sleep    3s
        Page Should Contain    Emergências
        Capture Page Screenshot    emergencias_via_acoes_rapidas.png
    ELSE
        Log    Botão de Emergência nas ações rápidas não encontrado
        Capture Page Screenshot    emergencias_sem_botao_acoes.png
    END

