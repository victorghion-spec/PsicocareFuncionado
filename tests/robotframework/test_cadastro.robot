*** Settings ***
Documentation    Testes de Cadastro do PsicoCare
Resource         resources/keywords.robot

Test Setup       Abrir PsicoCare
Test Teardown    Fechar PsicoCare

*** Test Cases ***
TC101 - Verificar Tela De Cadastro
    [Documentation]    Verifica se a tela de cadastro está corretamente exibida
    [Tags]    smoke    cadastro    ui
    Clicar Em Criar Conta
    Wait Until Element Is Visible    ${LOC_NOME_INPUT}    timeout=${TIMEOUT_MEDIO}
    Page Should Contain Element    ${LOC_EMAIL_INPUT}
    Page Should Contain Element    ${LOC_SENHA_INPUT}
    Capture Page Screenshot    tela_cadastro.png

TC102 - Cadastro Paciente Valido
    [Documentation]    Testa cadastro de paciente com dados válidos
    [Tags]    smoke    cadastro    paciente
    Clicar Em Criar Conta
    Preencher Dados Cadastro    Nome Teste    teste@email.com    senha123    (11) 99999-9999    01/01/1990
    Confirmar Cadastro
    Verificar Mensagem Sucesso
    Capture Page Screenshot    cadastro_paciente_sucesso.png

TC103 - Cadastro Psicologo Valido
    [Documentation]    Testa cadastro de psicólogo com dados válidos
    [Tags]    cadastro    psicologo
    Clicar Em Criar Conta
    Preencher Cadastro Psicologo    Dr. Teste    drteste@email.com    senha123    12345/SP    TCC
    Confirmar Cadastro
    Sleep    3s
    Capture Page Screenshot    cadastro_psicologo_sucesso.png

TC104 - Cadastro Com Email Invalido
    [Documentation]    Testa cadastro com email inválido (deve falhar)
    [Tags]    cadastro    negative
    Clicar Em Criar Conta
    Preencher Dados Cadastro    Nome Teste    email_invalido    senha123
    Confirmar Cadastro
    Sleep    2s
    Capture Page Screenshot    cadastro_email_invalido.png

TC105 - Cadastro Com Senha Fraca
    [Documentation]    Testa cadastro com senha muito curta (deve falhar)
    [Tags]    cadastro    negative
    Clicar Em Criar Conta
    Preencher Dados Cadastro    Nome Teste    teste@email.com    123
    Confirmar Cadastro
    Sleep    2s
    Capture Page Screenshot    cadastro_senha_fraca.png

TC106 - Cadastro Com Campos Vazios
    [Documentation]    Testa cadastro sem preencher campos obrigatórios (deve falhar)
    [Tags]    cadastro    negative
    Clicar Em Criar Conta
    Confirmar Cadastro
    Sleep    2s
    Verificar Mensagem Erro
    Capture Page Screenshot    cadastro_campos_vazios.png

TC107 - Cadastro Com Email Duplicado
    [Documentation]    Testa cadastro com email já existente (deve falhar)
    [Tags]    cadastro    negative
    Clicar Em Criar Conta
    Preencher Dados Cadastro    Nome Teste    ${EMAIL_PACIENTE_MIGUEL}    senha123
    Confirmar Cadastro
    Sleep    2s
    Verificar Mensagem Erro
    Capture Page Screenshot    cadastro_email_duplicado.png

