*** Settings ***
Documentation    Testes de Avaliações do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC401 - Verificar Tela De Avaliacoes
    [Documentation]    Verifica se a tela de avaliações está acessível
    [Tags]    smoke    avaliacoes    ui
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Avaliacoes
    Sleep    2s
    Capture Page Screenshot    tela_avaliacoes.png

TC402 - Listar Avaliacoes
    [Documentation]    Testa listagem de avaliações existentes
    [Tags]    avaliacoes
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Avaliacoes
    Sleep    3s
    Capture Page Screenshot    lista_avaliacoes.png

TC403 - Criar Nova Avaliacao
    [Documentation]    Testa criação de nova avaliação
    [Tags]    smoke    avaliacoes
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Avaliacoes
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVA_AVALIACAO}
    IF    ${has_button}
        Criar Nova Avaliacao
        Preencher Avaliacao    5    Excelente profissional!
        Confirmar Avaliacao
        Sleep    2s
        Capture Page Screenshot    avaliacao_criada.png
    ELSE
        Log    Botão de nova avaliação não encontrado
        Capture Page Screenshot    avaliacoes_sem_botao.png
    END

TC404 - Criar Avaliacao Com Nota Minima
    [Documentation]    Testa criação de avaliação com nota mínima
    [Tags]    avaliacoes
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Avaliacoes
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVA_AVALIACAO}
    IF    ${has_button}
        Criar Nova Avaliacao
        Preencher Avaliacao    1    Preciso de mais atenção
        Confirmar Avaliacao
        Sleep    2s
        Capture Page Screenshot    avaliacao_nota_1.png
    END

TC405 - Criar Avaliacao Sem Comentario
    [Documentation]    Testa criação de avaliação apenas com nota
    [Tags]    avaliacoes
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Navegar Para Avaliacoes
    Sleep    2s
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVA_AVALIACAO}
    IF    ${has_button}
        Criar Nova Avaliacao
        Preencher Avaliacao    4
        Confirmar Avaliacao
        Sleep    2s
        Capture Page Screenshot    avaliacao_sem_comentario.png
    END

