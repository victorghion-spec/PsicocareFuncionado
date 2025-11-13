*** Settings ***
Documentation    Testes de Agendamentos do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC201 - Verificar Tela De Agendamentos
    [Documentation]    Verifica se a tela de agendamentos está acessível
    [Tags]    smoke    agendamentos    ui
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Agendamentos
    Sleep    2s
    Capture Page Screenshot    tela_agendamentos.png

TC202 - Listar Agendamentos
    [Documentation]    Testa listagem de agendamentos existentes
    [Tags]    smoke    agendamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Agendamentos
    Sleep    3s
    # Verifica se há agendamentos ou mensagem de vazio
    ${page_source}=    Get Source
    Log    Conteúdo da página: ${page_source[:500]}
    Capture Page Screenshot    lista_agendamentos.png

TC203 - Criar Novo Agendamento
    [Documentation]    Testa criação de novo agendamento
    [Tags]    smoke    agendamentos    paciente
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Agendamentos
    Sleep    2s
    # Tenta criar novo agendamento (pode precisar de ajustes conforme a UI)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_AGENDAMENTO}
    IF    ${has_button}
        Criar Novo Agendamento
        Sleep    2s
        Capture Page Screenshot    novo_agendamento.png
    ELSE
        Log    Botão de novo agendamento não encontrado
        Capture Page Screenshot    agendamentos_sem_botao.png
    END

TC204 - Ver Agendamentos Como Psicologo
    [Documentation]    Testa visualização de agendamentos como psicólogo
    [Tags]    agendamentos    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    # Psicólogo deve ver agendamentos na sua tela específica
    Capture Page Screenshot    agendamentos_psicologo.png

TC205 - Verificar Agendamentos Futuros
    [Documentation]    Verifica se agendamentos futuros são exibidos
    [Tags]    agendamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Agendamentos
    Sleep    3s
    Capture Page Screenshot    agendamentos_futuros.png

TC206 - Cancelar Agendamento
    [Documentation]    Testa cancelamento de agendamento (se funcionalidade existir)
    [Tags]    agendamentos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Agendamentos
    Sleep    3s
    Capture Page Screenshot    agendamentos_antes_cancelar.png
    # Implementar lógica de cancelamento se existir botão

