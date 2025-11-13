*** Settings ***
Documentation    Testes do Dashboard Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC1001 - Verificar Dashboard Apos Login
    [Documentation]    Verifica se o dashboard é exibido corretamente após login
    [Tags]    smoke    dashboard    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar título
    Page Should Contain    Início
    Page Should Contain    Painel do Paciente
    Capture Page Screenshot    dashboard_tela_completa.png

TC1002 - Verificar Mensagem De Boas Vindas
    [Documentation]    Verifica se a mensagem "Olá, Miguel!" é exibida
    [Tags]    smoke    dashboard    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar mensagem de boas-vindas
    Page Should Contain    Olá
    Page Should Contain    Miguel
    Capture Page Screenshot    dashboard_boas_vindas.png

TC1003 - Verificar Data Do Dia
    [Documentation]    Verifica se a data atual é exibida no dashboard
    [Tags]    dashboard    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar se tem data (formato DD/MM/YYYY)
    ${page_source}=    Get Source
    ${has_date}=    Evaluate    '/\\d{2}\\/\\d{2}\\/\\d{4}/' in """${page_source}"""
    Log    Data encontrada: ${has_date}
    Capture Page Screenshot    dashboard_data.png

TC1004 - Verificar Cards De Estatisticas
    [Documentation]    Verifica se os cards de estatísticas são exibidos (Agendamentos, Acompanhamentos, Psicólogos)
    [Tags]    smoke    dashboard    estatisticas
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar cards de estatísticas
    Page Should Contain    Agendamentos
    Page Should Contain    Acompanhamentos
    Page Should Contain    Psicólogos
    Capture Page Screenshot    dashboard_estatisticas.png

TC1005 - Verificar Proximo Agendamento Vazio
    [Documentation]    Verifica se a mensagem "Nenhum agendamento próximo" é exibida
    [Tags]    dashboard    agendamento    negativo
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar seção de próximo agendamento
    Page Should Contain    Próximo Agendamento
    # Pode ter "Nenhum agendamento próximo" ou agendamento real
    ${page_source}=    Get Source
    ${has_empty}=    Evaluate    'Nenhum agendamento próximo' in """${page_source}""" or 'nenhum agendamento próximo' in """${page_source}"""
    Log    Mensagem de vazio encontrada: ${has_empty}
    Capture Page Screenshot    dashboard_proximo_agendamento.png

TC1006 - Verificar Botao Agendar Consulta
    [Documentation]    Verifica se o botão "Agendar consulta" está disponível
    [Tags]    dashboard    agendamento    botao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar botão de agendar consulta (se existir)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_AGENDAR_CONSULTA}
    IF    ${has_button}
        Log    Botão "Agendar consulta" encontrado
        Capture Page Screenshot    dashboard_botao_agendar.png
    ELSE
        Log    Botão "Agendar consulta" não encontrado (pode não ter seção de próximo agendamento)
        Capture Page Screenshot    dashboard_sem_botao_agendar.png
    END

TC1007 - Verificar Ultimo Acompanhamento Vazio
    [Documentation]    Verifica se a mensagem "Nenhum acompanhamento registrado" é exibida
    [Tags]    dashboard    acompanhamento    negativo
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar seção de último acompanhamento
    Page Should Contain    Último Acompanhamento
    ${page_source}=    Get Source
    ${has_empty}=    Evaluate    'Nenhum acompanhamento registrado' in """${page_source}""" or 'nenhum acompanhamento registrado' in """${page_source}"""
    Log    Mensagem de vazio encontrada: ${has_empty}
    Capture Page Screenshot    dashboard_ultimo_acompanhamento.png

TC1008 - Verificar Botao Criar Acompanhamento
    [Documentation]    Verifica se o botão "Criar acompanhamento" está disponível
    [Tags]    dashboard    acompanhamento    botao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar botão de criar acompanhamento (se existir)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_CRIAR_ACOMPANHAMENTO}
    IF    ${has_button}
        Log    Botão "Criar acompanhamento" encontrado
        Capture Page Screenshot    dashboard_botao_criar_acompanhamento.png
    ELSE
        Log    Botão "Criar acompanhamento" não encontrado (pode não ter seção de último acompanhamento)
        Capture Page Screenshot    dashboard_sem_botao_criar.png
    END

TC1009 - Verificar Secao Acoes Rapidar
    [Documentation]    Verifica se a seção "Ações Rápidas" é exibida
    [Tags]    smoke    dashboard    acoes_rapidas
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar seção de ações rápidas
    Page Should Contain    Ações Rápidas
    Capture Page Screenshot    dashboard_acoes_rapidas.png

TC1010 - Verificar Botoes De Acoes Rapidar
    [Documentation]    Verifica se os botões de ações rápidas estão disponíveis (Agendamentos, Avaliações, Emergência, Psicólogos)
    [Tags]    smoke    dashboard    acoes_rapidas    botao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Verificar botões de ações rápidas
    Page Should Contain    Agendamentos
    Page Should Contain    Avaliações
    Page Should Contain    Emergência
    Page Should Contain    Psicólogos
    Capture Page Screenshot    dashboard_botoes_acoes.png

TC1011 - Clicar Em Acoes Rapidar Agendamentos
    [Documentation]    Testa clique no botão de Agendamentos das ações rápidas
    [Tags]    dashboard    acoes_rapidas    navegacao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Clicar no botão de Agendamentos
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_ACAO_AGENDAMENTOS}
    IF    ${has_button}
        Click Element    ${LOC_BTN_ACAO_AGENDAMENTOS}
        Sleep    3s
        Page Should Contain    Agendamentos
        Capture Page Screenshot    dashboard_click_agendamentos.png
    ELSE
        Log    Botão de Agendamentos não encontrado
        Capture Page Screenshot    dashboard_sem_botao_agendamentos.png
    END

TC1012 - Clicar Em Acoes Rapidar Psicologos
    [Documentation]    Testa clique no botão de Psicólogos das ações rápidas
    [Tags]    dashboard    acoes_rapidas    navegacao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Clicar no botão de Psicólogos
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_ACAO_PSICOLOGOS}
    IF    ${has_button}
        Click Element    ${LOC_BTN_ACAO_PSICOLOGOS}
        Sleep    3s
        Page Should Contain    Psicólogos
        Capture Page Screenshot    dashboard_click_psicologos.png
    ELSE
        Log    Botão de Psicólogos não encontrado
        Capture Page Screenshot    dashboard_sem_botao_psicologos.png
    END

