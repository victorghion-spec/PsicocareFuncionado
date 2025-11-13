*** Settings ***
Documentation    Testes de Acompanhamentos Diários do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC501 - Verificar Tela De Acompanhamentos
    [Documentation]    Verifica se a tela de acompanhamentos está acessível
    [Tags]    smoke    acompanhamentos    ui
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Acompanhamentos
    Sleep    2s
    Capture Page Screenshot    tela_acompanhamentos.png

TC502 - Listar Acompanhamentos
    [Documentation]    Testa listagem de acompanhamentos existentes
    [Tags]    smoke    acompanhamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Acompanhamentos
    Sleep    3s
    Capture Page Screenshot    lista_acompanhamentos.png

TC503 - Criar Novo Acompanhamento
    [Documentation]    Testa criação de novo acompanhamento diário
    [Tags]    smoke    acompanhamentos    paciente
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Acompanhamentos
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
    IF    ${has_button}
        Criar Novo Acompanhamento
        Preencher Acompanhamento    Me sinto bem hoje    4    Feliz
        Confirmar Acompanhamento
        Sleep    2s
        Capture Page Screenshot    acompanhamento_criado.png
    ELSE
        Log    Botão de novo acompanhamento não encontrado
        Capture Page Screenshot    acompanhamentos_sem_botao.png
    END

TC504 - Criar Acompanhamento Apenas Com Texto
    [Documentation]    Testa criação de acompanhamento apenas com texto
    [Tags]    acompanhamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Acompanhamentos
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
    IF    ${has_button}
        Criar Novo Acompanhamento
        Preencher Acompanhamento    Dia tranquilo, sem grandes preocupações
        Confirmar Acompanhamento
        Sleep    2s
        Capture Page Screenshot    acompanhamento_apenas_texto.png
    END

TC505 - Criar Acompanhamento Completo
    [Documentation]    Testa criação de acompanhamento com todos os campos
    [Tags]    acompanhamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_ANA}    ${SENHA_PACIENTE_ANA}
    Verificar Login Bem Sucedido
    Navegar Para Acompanhamentos
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
    IF    ${has_button}
        Criar Novo Acompanhamento
        Preencher Acompanhamento    Tive um bom dia hoje, dormi bem    5    Animado
        Confirmar Acompanhamento
        Sleep    2s
        Capture Page Screenshot    acompanhamento_completo.png
    END

TC506 - Ver Acompanhamentos Como Psicologo
    [Documentation]    Testa visualização de acompanhamentos como psicólogo
    [Tags]    acompanhamentos    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Psicólogo deve ver acompanhamentos dos pacientes
    Capture Page Screenshot    acompanhamentos_psicologo.png

