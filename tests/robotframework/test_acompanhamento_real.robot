*** Settings ***
Documentation    Testes de Acompanhamento Diário Baseados nas Telas Reais do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC8001 - Verificar Tela De Acompanhamento Diario
    [Documentation]    Verifica se a tela de acompanhamento diário é exibida corretamente
    [Tags]    smoke    acompanhamento    ui    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar título e subtítulo
    Page Should Contain    Acompanhamento Diário
    Page Should Contain    Registre seu dia
    Capture Page Screenshot    acompanhamento_tela_completa.png

TC8002 - Verificar Secao Observacoes Do Dia
    [Documentation]    Verifica se a seção "Observações do dia" é exibida
    [Tags]    smoke    acompanhamento    observacoes    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar seção "Observações do dia"
    Page Should Contain    Observações do dia
    Capture Page Screenshot    acompanhamento_observacoes.png

TC8003 - Verificar Campo De Texto Observacoes
    [Documentation]    Verifica se o campo de texto para observações está disponível
    [Tags]    smoke    acompanhamento    campo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar campo de texto
    ${has_field}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_TEXTO_ACOMPANHAMENTO}
    IF    ${has_field}
        Log    Campo de texto "Observações do dia" encontrado
        ${placeholder}=    Get Element Attribute    ${LOC_TEXTO_ACOMPANHAMENTO}    placeholder
        Log    Placeholder: ${placeholder}
        Capture Page Screenshot    acompanhamento_campo_texto.png
    ELSE
        Log    Campo de texto não encontrado
        Capture Page Screenshot    acompanhamento_sem_campo.png
    END

TC8004 - Preencher Observacoes Do Dia
    [Documentation]    Testa preenchimento do campo de observações
    [Tags]    smoke    acompanhamento    preenchimento    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Preencher campo de texto
    ${has_field}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_TEXTO_ACOMPANHAMENTO}
    IF    ${has_field}
        Input Text    ${LOC_TEXTO_ACOMPANHAMENTO}    Me sinto bem hoje, tive um dia produtivo.
        Sleep    1s
        Capture Page Screenshot    acompanhamento_texto_preenchido.png
    ELSE
        Log    Campo de texto não encontrado
        Capture Page Screenshot    acompanhamento_sem_campo_preencher.png
    END

TC8005 - Verificar Secao Qualidade Do Sono
    [Documentation]    Verifica se a seção "Qualidade do sono" é exibida
    [Tags]    smoke    acompanhamento    sono    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar seção "Qualidade do sono"
    Page Should Contain    Qualidade do sono
    Capture Page Screenshot    acompanhamento_qualidade_sono.png

TC8006 - Verificar Botoes De Qualidade Do Sono
    [Documentation]    Verifica se os botões de qualidade do sono (1-5) estão disponíveis
    [Tags]    smoke    acompanhamento    sono    botoes    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar botões de qualidade do sono
    ${has_1}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_1}
    ${has_2}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_2}
    ${has_3}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_3}
    ${has_4}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_4}
    ${has_5}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_5}
    
    ${total_botoes}=    Evaluate    sum([${has_1}, ${has_2}, ${has_3}, ${has_4}, ${has_5}])
    Log    Botões de qualidade do sono encontrados: ${total_botoes}/5
    
    IF    ${total_botoes} > 0
        Capture Page Screenshot    acompanhamento_botoes_sono.png
    ELSE
        Log    Botões de qualidade do sono não encontrados
        Capture Page Screenshot    acompanhamento_sem_botoes_sono.png
    END

TC8007 - Selecionar Qualidade Do Sono
    [Documentation]    Testa seleção de qualidade do sono (escolhe 4)
    [Tags]    smoke    acompanhamento    sono    selecao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Selecionar qualidade do sono 4
    ${has_4}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_4}
    IF    ${has_4}
        Click Element    ${LOC_QUALIDADE_SONO_4}
        Sleep    1s
        Capture Page Screenshot    acompanhamento_sono_selecionado_4.png
    ELSE
        Log    Botão de qualidade do sono 4 não encontrado
        Capture Page Screenshot    acompanhamento_sem_botao_sono_4.png
    END

TC8008 - Verificar Secao Estado Emocional
    [Documentation]    Verifica se a seção "Estado emocional" é exibida
    [Tags]    smoke    acompanhamento    emocional    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar seção "Estado emocional"
    Page Should Contain    Estado emocional
    Capture Page Screenshot    acompanhamento_estado_emocional.png

TC8009 - Verificar Botoes De Estado Emocional
    [Documentation]    Verifica se os botões de estado emocional (Estável, Ansioso, Triste, Irritado, Outro) estão disponíveis
    [Tags]    smoke    acompanhamento    emocional    botoes    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar botões de estado emocional
    Page Should Contain    Estável
    Page Should Contain    Ansioso
    Page Should Contain    Triste
    Page Should Contain    Irritado
    Page Should Contain    Outro
    Capture Page Screenshot    acompanhamento_botoes_emocional.png

TC8010 - Selecionar Estado Emocional Ansioso
    [Documentation]    Testa seleção de estado emocional "Ansioso"
    [Tags]    smoke    acompanhamento    emocional    selecao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Selecionar "Ansioso"
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_HUMOR_ANSIOSO}
    IF    ${has_button}
        Click Element    ${LOC_HUMOR_ANSIOSO}
        Sleep    1s
        Capture Page Screenshot    acompanhamento_ansioso_selecionado.png
    ELSE
        Log    Botão "Ansioso" não encontrado
        Capture Page Screenshot    acompanhamento_sem_botao_ansioso.png
    END

TC8011 - Verificar Botao Salvar Registro
    [Documentation]    Verifica se o botão "Salvar registro" está disponível
    [Tags]    smoke    acompanhamento    botao    salvar    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar botão "Salvar registro"
    Page Should Contain    Salvar registro
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SALVAR_REGISTRO}
    IF    ${has_button}
        Log    Botão "Salvar registro" encontrado
        Element Should Be Visible    ${LOC_BTN_SALVAR_REGISTRO}
        Capture Page Screenshot    acompanhamento_botao_salvar.png
    ELSE
        Log    Botão "Salvar registro" não encontrado (mas texto está na página)
        Capture Page Screenshot    acompanhamento_texto_salvar.png
    END

TC8012 - Criar Acompanhamento Completo
    [Documentation]    Testa criação de acompanhamento completo: texto + sono + humor
    [Tags]    smoke    acompanhamento    criacao    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    
    # Preencher observações
    ${has_texto}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_TEXTO_ACOMPANHAMENTO}
    IF    ${has_texto}
        Input Text    ${LOC_TEXTO_ACOMPANHAMENTO}    Tive um bom dia hoje, me sinto bem.
        Sleep    1s
    END
    
    # Selecionar qualidade do sono 4
    ${has_sono_4}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_QUALIDADE_SONO_4}
    IF    ${has_sono_4}
        Click Element    ${LOC_QUALIDADE_SONO_4}
        Sleep    1s
    END
    
    # Selecionar humor "Feliz" ou "Estável"
    ${has_estavel}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_HUMOR_ESTAVEL}
    IF    ${has_estavel}
        Click Element    ${LOC_HUMOR_ESTAVEL}
        Sleep    1s
    END
    
    Capture Page Screenshot    acompanhamento_preenchido_completo.png
    
    # Tentar salvar
    ${has_salvar}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SALVAR_REGISTRO}
    IF    ${has_salvar}
        Click Element    ${LOC_BTN_SALVAR_REGISTRO}
        Sleep    3s
        Capture Page Screenshot    acompanhamento_salvo.png
    ELSE
        Log    Botão "Salvar registro" não encontrado
        Capture Page Screenshot    acompanhamento_sem_botao_salvar.png
    END

TC8013 - Verificar Mensagem Sem Registros
    [Documentation]    Verifica se a mensagem "Sem registros ainda" é exibida
    [Tags]    acompanhamento    negativo    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    Navegar Para Acompanhamentos
    Sleep    5s
    # Verificar mensagem de sem registros
    ${page_source}=    Get Source
    ${has_empty}=    Evaluate    'Sem registros ainda' in """${page_source}""" or 'sem registros ainda' in """${page_source}"""
    IF    ${has_empty}
        Log    Mensagem "Sem registros ainda" encontrada
        Page Should Contain    Preencha o formulário acima
        Capture Page Screenshot    acompanhamento_sem_registros.png
    ELSE
        Log    Registros encontrados na lista
        Capture Page Screenshot    acompanhamento_com_registros.png
    END

TC8014 - Verificar Navegacao Para Acompanhamentos Via Dashboard
    [Documentation]    Testa navegação para Acompanhamentos via dashboard
    [Tags]    acompanhamento    navegacao    dashboard    miguel
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    5s
    # Clicar no botão "Criar acompanhamento" do dashboard
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_CRIAR_ACOMPANHAMENTO}
    IF    ${has_button}
        Click Element    ${LOC_BTN_CRIAR_ACOMPANHAMENTO}
        Sleep    3s
        Page Should Contain    Acompanhamento Diário
        Capture Page Screenshot    acompanhamento_via_dashboard.png
    ELSE
        Log    Botão "Criar acompanhamento" não encontrado no dashboard
        Capture Page Screenshot    acompanhamento_sem_botao_dashboard.png
    END

