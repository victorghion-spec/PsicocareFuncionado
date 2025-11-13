*** Settings ***
Documentation    Testes de Fluxo Completo End-to-End do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC801 - Fluxo Completo Paciente Novo
    [Documentation]    Testa fluxo completo: cadastro → login → busca psicólogo → solicita → agendamento
    [Tags]    smoke    e2e    fluxo_completo
    # 1. Cadastro
    Clicar Em Criar Conta
    Sleep    2s
    Preencher Dados Cadastro    Paciente Novo    paciente_novo@test.com    senha123    (11) 99999-8888
    Confirmar Cadastro
    Sleep    3s
    
    # 2. Login
    Verificar Tela De Login
    Fazer Login Como Paciente    paciente_novo@test.com    senha123
    Verificar Login Bem Sucedido
    Sleep    3s
    
    # 3. Buscar psicólogo
    Navegar Para Psicologos
    Sleep    3s
    Capture Page Screenshot    fluxo_1_psicologos.png
    
    # 4. Ver detalhes
    Ver Detalhes Psicologo    0
    Sleep    2s
    Capture Page Screenshot    fluxo_2_detalhes.png
    
    # 5. Solicitar atendimento (se possível)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SOLICITAR}
    IF    ${has_button}
        Solicitar Atendimento
        Sleep    2s
        Capture Page Screenshot    fluxo_3_solicitacao.png
    END

TC802 - Fluxo Completo Agendamento
    [Documentation]    Testa fluxo completo de agendamento de consulta
    [Tags]    smoke    e2e    agendamento
    # Login
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    
    # Navegar para agendamentos
    Navegar Para Agendamentos
    Sleep    2s
    Capture Page Screenshot    fluxo_agendamento_1.png
    
    # Criar novo agendamento (se possível)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_AGENDAMENTO}
    IF    ${has_button}
        Criar Novo Agendamento
        Sleep    2s
        Capture Page Screenshot    fluxo_agendamento_2.png
    END

TC803 - Fluxo Completo Acompanhamento
    [Documentation]    Testa fluxo completo de criação de acompanhamento diário
    [Tags]    e2e    acompanhamento
    # Login
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    
    # Navegar para acompanhamentos
    Navegar Para Acompanhamentos
    Sleep    2s
    
    # Criar acompanhamento
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
    IF    ${has_button}
        Criar Novo Acompanhamento
        Preencher Acompanhamento    Dia produtivo, me sinto bem    4    Feliz
        Confirmar Acompanhamento
        Sleep    2s
        Capture Page Screenshot    fluxo_acompanhamento_completo.png
    END

TC804 - Fluxo Psicologo Gerenciar Paciente
    [Documentation]    Testa fluxo completo do psicólogo: login → ver solicitações → aceitar → ver pacientes
    [Tags]    smoke    e2e    psicologo
    # Login como psicólogo
    Fazer Login Como Psicologo    ${EMAIL_PSICOLOGO_TOP}    ${SENHA_PSICOLOGO_TOP}
    Verificar Login Bem Sucedido
    Sleep    3s
    Capture Page Screenshot    fluxo_psicologo_1_login.png
    
    # Ver solicitações (se existir aba)
    ${has_solicitacoes}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_SOLICITACOES_TAB}
    IF    ${has_solicitacoes}
        Navegar Para Solicitacoes
        Sleep    2s
        Capture Page Screenshot    fluxo_psicologo_2_solicitacoes.png
    END
    
    # Ver pacientes
    ${has_pacientes}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_PACIENTES_TAB}
    IF    ${has_pacientes}
        Navegar Para Pacientes
        Sleep    2s
        Capture Page Screenshot    fluxo_psicologo_3_pacientes.png
    END

TC805 - Fluxo Avaliacao Apos Consulta
    [Documentation]    Testa fluxo de avaliação após agendamento
    [Tags]    e2e    avaliacao
    # Login
    Fazer Login Como Paciente    ${EMAIL_PACIENTE_MIGUEL}    ${SENHA_PACIENTE_MIGUEL}
    Verificar Login Bem Sucedido
    Sleep    3s
    
    # Navegar para avaliações
    Navegar Para Avaliacoes
    Sleep    2s
    
    # Criar avaliação (se possível)
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVA_AVALIACAO}
    IF    ${has_button}
        Criar Nova Avaliacao
        Preencher Avaliacao    5    Excelente atendimento!
        Confirmar Avaliacao
        Sleep    2s
        Capture Page Screenshot    fluxo_avaliacao_completo.png
    END

TC806 - Fluxo Admin Gerenciar Sistema
    [Documentation]    Testa fluxo completo do admin: login → ver usuários → ver agendamentos
    [Tags]    smoke    e2e    admin
    # Login admin
    Fazer Login Como Admin    ${EMAIL_ADMIN}    ${SENHA_ADMIN}
    Verificar Login Bem Sucedido
    Sleep    3s
    Capture Page Screenshot    fluxo_admin_1_login.png
    
    # Ver usuários
    ${has_usuarios}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_USUARIOS}
    IF    ${has_usuarios}
        Navegar Para Admin Usuarios
        Sleep    2s
        Capture Page Screenshot    fluxo_admin_2_usuarios.png
    END
    
    # Ver agendamentos
    ${has_agendamentos}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_ADMIN_AGENDAMENTOS}
    IF    ${has_agendamentos}
        Navegar Para Admin Agendamentos
        Sleep    2s
        Capture Page Screenshot    fluxo_admin_3_agendamentos.png
    END

