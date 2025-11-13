*** Settings ***
Library          SeleniumLibrary
Library          RequestsLibrary
Resource         ../config.robot
Resource         ../locators.robot

*** Keywords ***
# ===== KEYWORDS DE NAVEGAÇÃO =====

Abrir PsicoCare
    [Documentation]    Abre o navegador e acessa o PsicoCare
    Open Browser    ${URL_FRONTEND}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT_MEDIO}
    Wait Until Page Contains Element    ${LOC_EMAIL_INPUT}    timeout=${TIMEOUT_LONGO}

Fechar PsicoCare
    [Documentation]    Fecha o navegador e tira screenshot final
    Capture Page Screenshot    final_screenshot.png
    Close All Browsers

Navegar Para Tab
    [Arguments]    ${nome_tab}
    [Documentation]    Navega para uma aba específica
    ${tab_locator}=    Set Variable    xpath=//a[contains(text(),'${nome_tab}')] | //button[contains(text(),'${nome_tab}')]
    Wait Until Element Is Visible    ${tab_locator}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${tab_locator}
    Sleep    2s

# ===== KEYWORDS DE LOGIN E AUTENTICAÇÃO =====

Selecionar Tipo Usuario
    [Arguments]    ${tipo}
    [Documentation]    Seleciona o tipo de usuário (paciente, psicologo, admin)
    ${tipo_lower}=    Convert To Lower Case    ${tipo}
    IF    '${tipo_lower}' == 'paciente'
        Click Element    ${LOC_BTN_PACIENTE}
    ELSE IF    '${tipo_lower}' == 'psicologo'
        Click Element    ${LOC_BTN_PSICOLOGO}
    ELSE IF    '${tipo_lower}' == 'admin'
        Click Element    ${LOC_BTN_ADMIN}
    END
    Sleep    1s

Preencher Login
    [Arguments]    ${email}    ${senha}
    [Documentation]    Preenche os campos de email e senha
    Wait Until Element Is Visible    ${LOC_EMAIL_INPUT}    timeout=${TIMEOUT_MEDIO}
    Input Text    ${LOC_EMAIL_INPUT}    ${email}
    Wait Until Element Is Visible    ${LOC_SENHA_INPUT}    timeout=${TIMEOUT_MEDIO}
    Input Password    ${LOC_SENHA_INPUT}    ${senha}

Clicar Botao Entrar
    [Documentation]    Clica no botão de entrar/login
    Wait Until Element Is Visible    ${LOC_BTN_ENTRAR}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_ENTRAR}
    Sleep    3s

Fazer Login
    [Arguments]    ${email}    ${senha}    ${tipo}=paciente
    [Documentation]    Realiza login completo no sistema
    [Tags]    login
    Selecionar Tipo Usuario    ${tipo}
    Preencher Login    ${email}    ${senha}
    Clicar Botao Entrar
    Sleep    2s

Fazer Login Como Paciente
    [Arguments]    ${email}    ${senha}
    [Documentation]    Realiza login como paciente
    Fazer Login    ${email}    ${senha}    paciente

Fazer Login Como Psicologo
    [Arguments]    ${email}    ${senha}
    [Documentation]    Realiza login como psicólogo
    Fazer Login    ${email}    ${senha}    psicologo

Fazer Login Como Admin
    [Arguments]    ${email}    ${senha}
    [Documentation]    Realiza login como administrador
    Fazer Login    ${email}    ${senha}    admin

Fazer Logout
    [Documentation]    Faz logout do sistema
    Click Element    ${LOC_BTN_SAIR}
    Sleep    2s

# ===== KEYWORDS DE CADASTRO =====

Clicar Em Criar Conta
    [Documentation]    Clica no link "Criar conta"
    Wait Until Element Is Visible    ${LOC_LINK_REGISTER}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_LINK_REGISTER}
    Sleep    2s

Preencher Dados Cadastro
    [Arguments]    ${nome}    ${email}    ${senha}    ${telefone}    ${nascimento}=
    [Documentation]    Preenche os dados básicos de cadastro
    Wait Until Element Is Visible    ${LOC_NOME_INPUT}    timeout=${TIMEOUT_MEDIO}
    Input Text    ${LOC_NOME_INPUT}    ${nome}
    Input Text    ${LOC_EMAIL_INPUT}    ${email}
    Input Password    ${LOC_SENHA_INPUT}    ${senha}
    IF    '${telefone}' != ''
        Input Text    ${LOC_TELEFONE_INPUT}    ${telefone}
    END
    IF    '${nascimento}' != ''
        Input Text    ${LOC_NASCIMENTO_INPUT}    ${nascimento}
    END

Preencher Cadastro Psicologo
    [Arguments]    ${nome}    ${email}    ${senha}    ${crp}    ${especialidade}=
    [Documentation]    Preenche dados específicos de cadastro de psicólogo
    Preencher Dados Cadastro    ${nome}    ${email}    ${senha}
    Input Text    ${LOC_CRP_INPUT}    ${crp}
    IF    '${especialidade}' != ''
        Input Text    ${LOC_ESPECIALIDADE_INPUT}    ${especialidade}
    END

Confirmar Cadastro
    [Documentation]    Clica no botão de confirmar cadastro
    Wait Until Element Is Visible    ${LOC_BTN_CADASTRAR}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_CADASTRAR}
    Sleep    3s

# ===== KEYWORDS DE AGENDAMENTOS =====

Navegar Para Agendamentos
    [Documentation]    Navega para a tela de agendamentos
    Navegar Para Tab    Agendamentos

Criar Novo Agendamento
    [Documentation]    Clica no botão para criar novo agendamento
    Wait Until Element Is Visible    ${LOC_BTN_NOVO_AGENDAMENTO}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_NOVO_AGENDAMENTO}
    Sleep    2s

Preencher Dados Agendamento
    [Arguments]    ${data}    ${horario}    ${psicologo_id}=
    [Documentation]    Preenche os dados do agendamento
    IF    '${data}' != ''
        Input Text    ${LOC_CALENDARIO}    ${data}
    END
    IF    '${horario}' != ''
        Input Text    ${LOC_HORARIO_SELECT}    ${horario}
    END
    IF    '${psicologo_id}' != ''
        Select From List By Value    ${LOC_PSICOLOGO_SELECT}    ${psicologo_id}
    END

Confirmar Agendamento
    [Documentation]    Confirma o agendamento
    Wait Until Element Is Visible    ${LOC_BTN_CONFIRMAR_AGENDAMENTO}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_CONFIRMAR_AGENDAMENTO}
    Sleep    3s

Verificar Agendamento Criado
    [Documentation]    Verifica se o agendamento foi criado com sucesso
    Wait Until Element Is Visible    ${LOC_MENSAGEM_SUCESSO}    timeout=${TIMEOUT_MEDIO}    error=Nenhuma mensagem de sucesso encontrada

# ===== KEYWORDS DE PSICÓLOGOS =====

Navegar Para Psicologos
    [Documentation]    Navega para a tela de psicólogos
    Navegar Para Tab    Psicólogos

Buscar Psicologo
    [Arguments]    ${especialidade}=
    [Documentation]    Busca psicólogos por especialidade
    IF    '${especialidade}' != ''
        Input Text    ${LOC_FILTRO_ESPECIALIDADE}    ${especialidade}
        Click Element    ${LOC_BTN_BUSCAR}
        Sleep    2s
    END

Ver Detalhes Psicologo
    [Arguments]    ${indice}=0
    [Documentation]    Clica para ver detalhes de um psicólogo
    ${cards}=    Get WebElements    ${LOC_CARD_PSICOLOGO}
    IF    ${cards.__len__()} > ${indice}
        Click Element    ${cards[${indice}]}
        Sleep    2s
    END

Solicitar Atendimento
    [Documentation]    Solicita atendimento com um psicólogo
    Wait Until Element Is Visible    ${LOC_BTN_SOLICITAR}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_SOLICITAR}
    Sleep    2s

# ===== KEYWORDS DE AVALIAÇÕES =====

Navegar Para Avaliacoes
    [Documentation]    Navega para a tela de avaliações
    Navegar Para Tab    Avaliações

Criar Nova Avaliacao
    [Documentation]    Cria uma nova avaliação
    Wait Until Element Is Visible    ${LOC_BTN_NOVA_AVALIACAO}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_NOVA_AVALIACAO}
    Sleep    2s

Preencher Avaliacao
    [Arguments]    ${nota}    ${comentario}=
    [Documentation]    Preenche os dados da avaliação
    Select From List By Value    ${LOC_NOTA_SELECT}    ${nota}
    IF    '${comentario}' != ''
        Input Text    ${LOC_COMENTARIO_INPUT}    ${comentario}
    END

Confirmar Avaliacao
    [Documentation]    Confirma a avaliação
    Click Element    ${LOC_BTN_CONFIRMAR}
    Sleep    2s

# ===== KEYWORDS DE ACOMPANHAMENTOS =====

Navegar Para Acompanhamentos
    [Documentation]    Navega para a tela de acompanhamentos
    Navegar Para Tab    Acompanhamentos

Criar Novo Acompanhamento
    [Documentation]    Cria um novo acompanhamento diário
    ${has_button}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
    IF    ${has_button}
        Wait Until Element Is Visible    ${LOC_BTN_NOVO_ACOMPANHAMENTO}    timeout=${TIMEOUT_MEDIO}
        Click Element    ${LOC_BTN_NOVO_ACOMPANHAMENTO}
        Sleep    2s
    ELSE
        Log    Botão de novo acompanhamento não encontrado (pode já estar na tela)
    END

Preencher Acompanhamento
    [Arguments]    ${texto}=    ${qualidade_sono}=    ${humor}=
    [Documentation]    Preenche os dados do acompanhamento
    IF    '${texto}' != ''
        ${has_field}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_TEXTO_ACOMPANHAMENTO}
        IF    ${has_field}
            Input Text    ${LOC_TEXTO_ACOMPANHAMENTO}    ${texto}
        END
    END
    
    IF    '${qualidade_sono}' != ''
        ${sono_locator}=    Set Variable If
        ...    '${qualidade_sono}' == '1'    ${LOC_QUALIDADE_SONO_1}
        ...    '${qualidade_sono}' == '2'    ${LOC_QUALIDADE_SONO_2}
        ...    '${qualidade_sono}' == '3'    ${LOC_QUALIDADE_SONO_3}
        ...    '${qualidade_sono}' == '4'    ${LOC_QUALIDADE_SONO_4}
        ...    '${qualidade_sono}' == '5'    ${LOC_QUALIDADE_SONO_5}
        ...    ${LOC_QUALIDADE_SONO}
        
        ${has_sono}=    Run Keyword And Return Status    Page Should Contain Element    ${sono_locator}
        IF    ${has_sono}
            Click Element    ${sono_locator}
            Sleep    1s
        END
    END
    
    IF    '${humor}' != ''
        ${humor_locator}=    Set Variable If
        ...    '${humor}' == 'Estável'    ${LOC_HUMOR_ESTAVEL}
        ...    '${humor}' == 'Ansioso'    ${LOC_HUMOR_ANSIOSO}
        ...    '${humor}' == 'Triste'    ${LOC_HUMOR_TRISTE}
        ...    '${humor}' == 'Irritado'    ${LOC_HUMOR_IRRITADO}
        ...    '${humor}' == 'Outro'    ${LOC_HUMOR_OUTRO}
        ...    ${LOC_HUMOR_SELECT}
        
        ${has_humor}=    Run Keyword And Return Status    Page Should Contain Element    ${humor_locator}
        IF    ${has_humor}
            Click Element    ${humor_locator}
            Sleep    1s
        ELSE
            # Tentar com select
            Select From List By Label    ${LOC_HUMOR_SELECT}    ${humor}
        END
    END

Confirmar Acompanhamento
    [Documentation]    Confirma o acompanhamento clicando em "Salvar registro"
    ${has_salvar}=    Run Keyword And Return Status    Page Should Contain Element    ${LOC_BTN_SALVAR_REGISTRO}
    IF    ${has_salvar}
        Click Element    ${LOC_BTN_SALVAR_REGISTRO}
    ELSE
        Click Element    ${LOC_BTN_CONFIRMAR}
    END
    Sleep    3s

# ===== KEYWORDS DE PERFIL =====

Navegar Para Perfil
    [Documentation]    Navega para a tela de perfil
    Navegar Para Tab    Perfil

Editar Perfil
    [Documentation]    Abre a tela de edição de perfil
    Wait Until Element Is Visible    ${LOC_BTN_EDITAR_PERFIL}    timeout=${TIMEOUT_MEDIO}
    Click Element    ${LOC_BTN_EDITAR_PERFIL}
    Sleep    2s

Verificar Dados Perfil
    [Arguments]    ${nome_esperado}=    ${email_esperado}=
    [Documentation]    Verifica os dados do perfil
    IF    '${nome_esperado}' != ''
        Element Should Contain    ${LOC_NOME_PERFIL}    ${nome_esperado}
    END
    IF    '${email_esperado}' != ''
        Element Should Contain    ${LOC_EMAIL_PERFIL}    ${email_esperado}
    END

# ===== KEYWORDS DE PACIENTES (Psicólogo) =====

Navegar Para Pacientes
    [Documentation]    Navega para a tela de pacientes (psicólogo)
    Navegar Para Tab    Pacientes

Ver Detalhes Paciente
    [Arguments]    ${indice}=0
    [Documentation]    Visualiza detalhes de um paciente
    ${cards}=    Get WebElements    ${LOC_CARD_PACIENTE}
    IF    ${cards.__len__()} > ${indice}
        Click Element    ${cards[${indice}]}
        Sleep    2s
    END

# ===== KEYWORDS DE SOLICITAÇÕES (Psicólogo) =====

Navegar Para Solicitacoes
    [Documentation]    Navega para a tela de solicitações (psicólogo)
    Navegar Para Tab    Solicitações

Aceitar Solicitacao
    [Arguments]    ${indice}=0
    [Documentation]    Aceita uma solicitação de atendimento
    ${botoes}=    Get WebElements    ${LOC_BTN_ACEITAR_SOLICITACAO}
    IF    ${botoes.__len__()} > ${indice}
        Click Element    ${botoes[${indice}]}
        Sleep    2s
    END

Recusar Solicitacao
    [Arguments]    ${indice}=0
    [Documentation]    Recusa uma solicitação de atendimento
    ${botoes}=    Get WebElements    ${LOC_BTN_RECUSAR_SOLICITACAO}
    IF    ${botoes.__len__()} > ${indice}
        Click Element    ${botoes[${indice}]}
        Sleep    2s
    END

# ===== KEYWORDS DE ADMIN =====

Verificar Dashboard Admin
    [Documentation]    Verifica se está no dashboard admin
    Wait Until Element Is Visible    ${LOC_ADMIN_DASHBOARD}    timeout=${TIMEOUT_MEDIO}

Navegar Para Admin Usuarios
    [Documentation]    Navega para a tela de usuários do admin
    Click Element    ${LOC_ADMIN_USUARIOS}
    Sleep    2s

Navegar Para Admin Agendamentos
    [Documentation]    Navega para a tela de agendamentos do admin
    Click Element    ${LOC_ADMIN_AGENDAMENTOS}
    Sleep    2s

Editar Usuario Admin
    [Arguments]    ${indice}=0
    [Documentation]    Edita um usuário via admin
    ${botoes}=    Get WebElements    ${LOC_BTN_EDITAR_USUARIO}
    IF    ${botoes.__len__()} > ${indice}
        Click Element    ${botoes[${indice}]}
        Sleep    2s
    END

Excluir Usuario Admin
    [Arguments]    ${indice}=0
    [Documentation]    Exclui um usuário via admin
    ${botoes}=    Get WebElements    ${LOC_BTN_EXCLUIR_USUARIO}
    IF    ${botoes.__len__()} > ${indice}
        Click Element    ${botoes[${indice}]}
        Sleep    1s
        Click Element    ${LOC_CONFIRMAR_EXCLUSAO}
        Sleep    2s
    END

# ===== KEYWORDS DE VERIFICAÇÃO =====

Verificar Tela De Login
    [Documentation]    Verifica se está na tela de login
    Wait Until Element Is Visible    ${LOC_EMAIL_INPUT}    timeout=${TIMEOUT_MEDIO}
    Wait Until Element Is Visible    ${LOC_SENHA_INPUT}    timeout=${TIMEOUT_MEDIO}
    Wait Until Element Is Visible    ${LOC_BTN_ENTRAR}    timeout=${TIMEOUT_MEDIO}

Verificar Login Bem Sucedido
    [Documentation]    Verifica se o login foi bem sucedido (não está mais na tela de login)
    Sleep    3s
    ${current_url}=    Get Location
    Should Not Contain    ${current_url}    /login
    Log    Login realizado com sucesso! URL atual: ${current_url}

Verificar Elemento Visivel
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT_MEDIO}
    [Documentation]    Verifica se um elemento está visível na tela
    Wait Until Element Is Visible    ${locator}    timeout=${timeout}
    Element Should Be Visible    ${locator}

Verificar Mensagem Sucesso
    [Documentation]    Verifica se há mensagem de sucesso
    Wait Until Element Is Visible    ${LOC_MENSAGEM_SUCESSO}    timeout=${TIMEOUT_MEDIO}

Verificar Mensagem Erro
    [Documentation]    Verifica se há mensagem de erro
    Wait Until Element Is Visible    ${LOC_MENSAGEM_ERRO}    timeout=${TIMEOUT_MEDIO}

# ===== KEYWORDS DE API =====

Criar Sessao API
    [Documentation]    Cria uma sessão para requisições HTTP na API
    Create Session    psicocare_api    ${URL_API}    verify=True

Testar API Login
    [Arguments]    ${email}    ${senha}    ${tipo}=paciente
    [Documentation]    Testa o login via API e retorna o token
    [Tags]    api
    Criar Sessao API
    ${endpoint}=    Set Variable If
    ...    '${tipo}' == 'paciente'    /pacientes/login
    ...    '${tipo}' == 'psicologo'    /psicologos/login
    ...    '${tipo}' == 'admin'    /admin/login
    ${body}=    Create Dictionary    email=${email}    senha=${senha}
    ${headers}=    Create Dictionary    Content-Type=application/json
    ${response}=    POST On Session    psicocare_api    ${endpoint}    json=${body}    headers=${headers}
    Should Be Equal As Numbers    ${response.status_code}    200
    ${token}=    Get From Dictionary    ${response.json()}    token
    [Return]    ${token}

Verificar API Online
    [Documentation]    Verifica se a API está respondendo
    [Tags]    api
    Create Session    psicocare_api    ${URL_API}
    ${response}=    GET On Session    psicocare_api    /    expected_status=any
    Log    Status da API: ${response.status_code}
    [Return]    ${response.status_code}

Fazer Requisicao API
    [Arguments]    ${metodo}    ${endpoint}    ${body}=    ${token}=
    [Documentation]    Faz uma requisição genérica à API
    Criar Sessao API
    ${headers}=    Create Dictionary    Content-Type=application/json
    IF    '${token}' != ''
        Set To Dictionary    ${headers}    Authorization    Bearer ${token}
    END
    ${response}=    Run Keyword If    '${metodo}' == 'GET'    GET On Session    psicocare_api    ${endpoint}    headers=${headers}
    ...    ELSE IF    '${metodo}' == 'POST'    POST On Session    psicocare_api    ${endpoint}    json=${body}    headers=${headers}
    ...    ELSE IF    '${metodo}' == 'PUT'    PUT On Session    psicocare_api    ${endpoint}    json=${body}    headers=${headers}
    ...    ELSE IF    '${metodo}' == 'DELETE'    DELETE On Session    psicocare_api    ${endpoint}    headers=${headers}
    [Return]    ${response}
