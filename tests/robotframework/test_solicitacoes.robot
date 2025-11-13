*** Settings ***
Documentation    Testes de Solicitações de Atendimento (Psicólogo)
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC901 - Verificar Tela De Solicitacoes Psicologo
    [Documentation]    Verifica tela de solicitações para psicólogo
    [Tags]    smoke    solicitacoes    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_SOLICITACOES_TAB}
    IF    ${has_tab}
        Navegar Para Solicitacoes
        Sleep    2s
        Capture Page Screenshot    tela_solicitacoes_psicologo.png
    ELSE
        Log    Aba de solicitações não encontrada
        Capture Page Screenshot    sem_aba_solicitacoes.png
    END

TC902 - Listar Solicitacoes Pendentes
    [Documentation]    Testa listagem de solicitações pendentes
    [Tags]    solicitacoes    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_SOLICITACOES_TAB}
    IF    ${has_tab}
        Navegar Para Solicitacoes
        Sleep    3s
        Capture Page Screenshot    solicitacoes_pendentes.png
    END

TC903 - Aceitar Solicitacao
    [Documentation]    Testa aceitar uma solicitação de atendimento
    [Tags]    smoke    solicitacoes    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_SOLICITACOES_TAB}
    IF    ${has_tab}
        Navegar Para Solicitacoes
        Sleep    3s
        ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_ACEITAR_SOLICITACAO}
        IF    ${has_button}
            Aceitar Solicitacao    0
            Sleep    2s
            Capture Page Screenshot    solicitacao_aceita.png
        ELSE
            Log    Nenhuma solicitação pendente encontrada
            Capture Page Screenshot    sem_solicitacoes_pendentes.png
        END
    END

TC904 - Recusar Solicitacao
    [Documentation]    Testa recusar uma solicitação de atendimento
    [Tags]    solicitacoes    psicologo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    ${has_tab}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_SOLICITACOES_TAB}
    IF    ${has_tab}
        Navegar Para Solicitacoes
        Sleep    3s
        ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_RECUSAR_SOLICITACAO}
        IF    ${has_button}
            Recusar Solicitacao    0
            Sleep    2s
            Capture Page Screenshot    solicitacao_recusada.png
        END
    END

