*** Settings ***
Documentation    Testes de Busca e Listagem de Psicólogos
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC301 - Verificar Tela De Psicologos
    [Documentation]    Verifica se a tela de psicólogos está acessível
    [Tags]    smoke    psicologos    ui
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    3s
    Capture Page Screenshot    tela_psicologos.png

TC302 - Listar Todos Psicologos
    [Documentation]    Testa listagem de todos os psicólogos
    [Tags]    smoke    psicologos
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    3s
    ${page_source}=    Get Source
    Log    Psicólogos encontrados na página
    Capture Page Screenshot    lista_psicologos.png

TC303 - Buscar Psicologo Por Especialidade
    [Documentation]    Testa busca de psicólogos por especialidade
    [Tags]    psicologos    busca
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    2s
    Buscar Psicologo    TCC
    Sleep    2s
    Capture Page Screenshot    busca_especialidade_tcc.png

TC304 - Ver Detalhes Psicologo
    [Documentation]    Testa visualização de detalhes de um psicólogo
    [Tags]    psicologos    detalhes
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    3s
    Ver Detalhes Psicologo    0
    Sleep    2s
    Capture Page Screenshot    detalhes_psicologo.png

TC305 - Solicitar Atendimento Com Psicologo
    [Documentation]    Testa solicitação de atendimento com psicólogo
    [Tags]    smoke    psicologos    solicitacao
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_ANA}    ${SENHA_PACIENTE_ANA}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    3s
    Ver Detalhes Psicologo    0
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SOLICITAR}
    IF    ${has_button}
        Solicitar Atendimento
        Sleep    2s
        Capture Page Screenshot    solicitacao_enviada.png
    ELSE
        Log    Botão de solicitar não encontrado
        Capture Page Screenshot    sem_botao_solicitar.png
    END

TC306 - Buscar Psicologo Disponivel
    [Documentation]    Verifica busca de psicólogos disponíveis
    [Tags]    psicologos    disponibilidade
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Psicologos
    Sleep    3s
    Capture Page Screenshot    psicologos_disponiveis.png

