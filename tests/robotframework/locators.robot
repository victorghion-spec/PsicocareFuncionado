*** Settings ***
Documentation    Locators dos elementos do PsicoCare - Cobertura Completa

*** Variables ***
# ===== LOCATORS DE LOGIN E AUTENTICAÇÃO =====
${LOC_EMAIL_INPUT}         css=input[type="email"],css=input[placeholder*="Email" i],css=input[placeholder*="email" i]
${LOC_SENHA_INPUT}         css=input[type="password"],css=input[placeholder*="Senha" i],css=input[placeholder*="senha" i]
${LOC_BTN_ENTRAR}          css=button:contains("Entrar"),css=button:contains("Login"),xpath=//button[contains(text(),'Entrar')],css=button[type="submit"]
${LOC_BTN_PACIENTE}        xpath=//button[contains(text(),'Paciente')]
${LOC_BTN_PSICOLOGO}       xpath=//button[contains(text(),'Psicólogo')]
${LOC_BTN_ADMIN}           xpath=//button[contains(text(),'Admin')]
${LOC_LOGO}                css=[data-testid="logo"],css=img[alt*="Logo" i],css=img[src*="logo" i]
${LOC_TITULO_LOGIN}        xpath=//h1[contains(text(),'Login')] | //h2[contains(text(),'Login')]
${LOC_LINK_REGISTER}       xpath=//a[contains(text(),'Criar conta')] | //a[contains(text(),'Cadastrar')]
${LOC_LINK_ESQUECI_SENHA}  xpath=//a[contains(text(),'Esqueci')] | //a[contains(text(),'Recuperar')]

# ===== LOCATORS DE CADASTRO =====
${LOC_NOME_INPUT}          css=input[name="nome"],css=input[placeholder*="Nome" i]
${LOC_TELEFONE_INPUT}      css=input[name="telefone"],css=input[placeholder*="Telefone" i],css=input[type="tel"]
${LOC_NASCIMENTO_INPUT}    css=input[name="nascimento"],css=input[type="date"]
${LOC_TIPO_USUARIO}        css=input[name="tipo"],css=select[name="tipo"]
${LOC_CRP_INPUT}           css=input[name="crp"],css=input[placeholder*="CRP" i]
${LOC_ESPECIALIDADE_INPUT} css=input[name="especialidade"],css=input[placeholder*="Especialidade" i]
${LOC_BTN_CADASTRAR}       xpath=//button[contains(text(),'Cadastrar')] | //button[contains(text(),'Criar conta')]
${LOC_BTN_CANCELAR}        xpath=//button[contains(text(),'Cancelar')]

# ===== LOCATORS DO DASHBOARD =====
${LOC_DASHBOARD}           css=main, css=[data-testid="dashboard"]
${LOC_NAVBAR}              css=nav, css=[data-testid="navbar"]
${LOC_TAB_BAR}             css=[role="tablist"],css=[aria-label*="tab"]
${LOC_TITULO_INICIO}       xpath=//text()[contains(.,'Início')] | //h1[contains(text(),'Início')] | //text()[contains(.,'Painel do Paciente')]
${LOC_BOAS_VINDAS}         xpath=//text()[contains(.,'Olá')] | //text()[contains(.,'Olá, Miguel')]
${LOC_DATA_HOJE}           xpath=//text()[contains(.,'13/11/2025')] | //text()[matches(.,'\\d{2}/\\d{2}/\\d{4}')]
${LOC_CARD_AGENDAMENTOS_STAT} xpath=//text()[contains(.,'Agendamentos')]/ancestor::*[contains(@class,'card') or contains(@class,'stat')][1]
${LOC_CARD_ACOMPANHAMENTOS_STAT} xpath=//text()[contains(.,'Acompanhamentos')]/ancestor::*[contains(@class,'card') or contains(@class,'stat')][1]
${LOC_CARD_PSICOLOGOS_STAT} xpath=//text()[contains(.,'Psicólogos')]/ancestor::*[contains(@class,'card') or contains(@class,'stat')][1]
${LOC_PROXIMO_AGENDAMENTO} xpath=//text()[contains(.,'Próximo Agendamento')] | //text()[contains(.,'próximo agendamento')]
${LOC_NENHUM_AGENDAMENTO_PROXIMO} xpath=//text()[contains(.,'Nenhum agendamento próximo')] | //text()[contains(.,'nenhum agendamento próximo')]
${LOC_ULTIMO_ACOMPANHAMENTO} xpath=//text()[contains(.,'Último Acompanhamento')] | //text()[contains(.,'último acompanhamento')]
${LOC_NENHUM_ACOMPANHAMENTO_REGISTRADO} xpath=//text()[contains(.,'Nenhum acompanhamento registrado')] | //text()[contains(.,'nenhum acompanhamento registrado')]
${LOC_BTN_CRIAR_ACOMPANHAMENTO} xpath=//button[contains(text(),'Criar acompanhamento')] | //text()[contains(.,'Criar acompanhamento')]/parent::button
${LOC_ACOES_RAPIDAS}       xpath=//text()[contains(.,'Ações Rápidas')] | //text()[contains(.,'ações rápidas')]
${LOC_BTN_ACAO_AGENDAMENTOS} xpath=//text()[contains(.,'Agendamentos')]/ancestor::button[1]
${LOC_BTN_ACAO_AVALIACOES} xpath=//text()[contains(.,'Avaliações')]/ancestor::button[1]
${LOC_BTN_ACAO_EMERGENCIA} xpath=//text()[contains(.,'Emergência')]/ancestor::button[1]
${LOC_BTN_ACAO_PSICOLOGOS} xpath=//text()[contains(.,'Psicólogos')]/ancestor::button[1]
${LOC_BTN_SAIR}            xpath=//button[contains(text(),'Sair')] | //button[contains(text(),'Logout')] | //text()[contains(.,'Sair')]/parent::button
${LOC_USER_MENU}           css=[data-testid="user-menu"],css=button[aria-label*="menu" i]

# ===== LOCATORS DE AGENDAMENTOS =====
${LOC_AGENDAMENTOS_TAB}    xpath=//a[contains(text(),'Agendamentos')] | //button[contains(text(),'Agendamentos')] | //text()[contains(.,'Agendam.')]/parent::*
${LOC_TITULO_AGENDAMENTOS} xpath=//text()[contains(.,'Agendamentos')] | //h1[contains(text(),'Agendamentos')] | //h2[contains(text(),'Agendamentos')]
${LOC_SUBTITULO_AGENDAMENTOS} xpath=//text()[contains(.,'Gerencie suas consultas')] | //text()[contains(.,'gerencie suas consultas')]
${LOC_LISTA_AGENDAMENTOS}  css=[data-testid="agendamentos-list"]
${LOC_BTN_NOVO_AGENDAMENTO} xpath=//button[contains(text(),'Novo')] | //button[contains(text(),'Agendar')] | //text()[contains(.,'Novo Agendamento')]
${LOC_NENHUM_PSICOLOGO_VINCULADO} xpath=//text()[contains(.,'Nenhum psicólogo vinculado encontrado')] | //text()[contains(.,'nenhum psicólogo vinculado')]
${LOC_MSG_PSICOLOGO_VINCULADO} xpath=//text()[contains(.,'Para agendar uma consulta')] | //text()[contains(.,'você precisa solicitar um atendimento')]
${LOC_BTN_IR_PARA_PSICOLOGOS} xpath=//button[contains(text(),'Ir para Psicólogos')] | //text()[contains(.,'Ir para Psicólogos')]/parent::button | //text()[contains(.,'Ir para Psicólogos')]/parent::*
${LOC_BTN_RECARREGAR}     xpath=//button[contains(text(),'Recarregar')] | //text()[contains(.,'Recarregar')]
${LOC_NENHUM_AGENDAMENTO} xpath=//text()[contains(.,'Nenhum agendamento encontrado')] | //text()[contains(.,'Crie um novo agendamento acima')]
${LOC_CALENDARIO}          css=[data-testid="calendar"],css=input[type="date"]
${LOC_HORARIO_SELECT}      css=select[name="horario"],css=input[type="time"]
${LOC_PSICOLOGO_SELECT}    css=select[name="psicologo"]
${LOC_BTN_CONFIRMAR_AGENDAMENTO} xpath=//button[contains(text(),'Confirmar')]
${LOC_BTN_AGENDAR_CONSULTA} xpath=//button[contains(text(),'Agendar consulta')] | //text()[contains(.,'Agendar consulta')]/parent::button
${LOC_CARD_AGENDAMENTO}    css=[data-testid="agendamento-card"]

# ===== LOCATORS DE PSICÓLOGOS =====
${LOC_PSICOLOGOS_TAB}      xpath=//a[contains(text(),'Psicólogos')] | //button[contains(text(),'Psicólogos')]
${LOC_TITULO_PSICOLOGOS}   xpath=//text()[contains(.,'Psicólogos disponíveis')] | //h1[contains(text(),'Psicólogos')] | //h2[contains(text(),'Psicólogos')]
${LOC_NENHUM_PSICOLOGO}    xpath=//text()[contains(.,'Nenhum psicólogo disponível no momento')] | //text()[contains(.,'nenhum psicólogo disponível')]
${LOC_LISTA_PSICOLOGOS}    css=[data-testid="psicologos-list"]
${LOC_CARD_PSICOLOGO}      css=[data-testid="psicologo-card"]
${LOC_BTN_VER_DETALHES}    xpath=//button[contains(text(),'Ver detalhes')] | //button[contains(text(),'Detalhes')]
${LOC_BTN_SOLICITAR}       xpath=//button[contains(text(),'Solicitar')] | //button[contains(text(),'Aceitar')]
${LOC_FILTRO_ESPECIALIDADE} css=select[name="especialidade"],css=input[placeholder*="Especialidade" i]
${LOC_BTN_BUSCAR}          xpath=//button[contains(text(),'Buscar')] | //button[@type="submit"]

# ===== LOCATORS DE AVALIAÇÕES =====
${LOC_AVALIACOES_TAB}      xpath=//a[contains(text(),'Avaliações')] | //button[contains(text(),'Avaliações')]
${LOC_LISTA_AVALIACOES}    css=[data-testid="avaliacoes-list"]
${LOC_BTN_NOVA_AVALIACAO}  xpath=//button[contains(text(),'Avaliar')] | //button[contains(text(),'Nova avaliação')]
${LOC_NOTA_SELECT}         css=select[name="nota"],css=input[type="number"][min="1"][max="5"]
${LOC_COMENTARIO_INPUT}    css=textarea[name="comentario"],css=textarea[placeholder*="Comentário" i]

# ===== LOCATORS DE ACOMPANHAMENTOS =====
${LOC_ACOMPANHAMENTOS_TAB} xpath=//a[contains(text(),'Acompanhamentos')] | //button[contains(text(),'Acompanhamentos')]
${LOC_TITULO_ACOMPANHAMENTO} xpath=//text()[contains(.,'Acompanhamento Diário')] | //text()[contains(.,'acompanhamento diário')]
${LOC_SUBTITULO_ACOMPANHAMENTO} xpath=//text()[contains(.,'Registre seu dia')] | //text()[contains(.,'registre seu dia')]
${LOC_LISTA_ACOMPANHAMENTOS} css=[data-testid="acompanhamentos-list"]
${LOC_BTN_NOVO_ACOMPANHAMENTO} xpath=//button[contains(text(),'Novo acompanhamento')] | //button[contains(text(),'Criar acompanhamento')]
${LOC_OBSERVACOES_DIA}     xpath=//text()[contains(.,'Observações do dia')] | //label[contains(text(),'Observações')]
${LOC_TEXTO_ACOMPANHAMENTO} css=textarea[name="texto"],css=textarea[placeholder*="Descreva sintomas" i],css=textarea[placeholder*="observações clínicas" i],css=input[type="text"][name="texto"],xpath=//textarea[contains(@placeholder,'sintomas')]
${LOC_QUALIDADE_SONO_TITULO} xpath=//text()[contains(.,'Qualidade do sono')] | //text()[contains(.,'qualidade do sono')]
${LOC_QUALIDADE_SONO}      css=select[name="qualidade_sono"],css=input[type="number"][name="qualidade_sono"],xpath=//button[contains(text(),'1')],xpath=//button[contains(text(),'2')],xpath=//button[contains(text(),'3')],xpath=//button[contains(text(),'4')],xpath=//button[contains(text(),'5')]
${LOC_QUALIDADE_SONO_1}    xpath=//button[contains(text(),'1')] | //text()[.='1']/parent::button
${LOC_QUALIDADE_SONO_2}    xpath=//button[contains(text(),'2')] | //text()[.='2']/parent::button
${LOC_QUALIDADE_SONO_3}    xpath=//button[contains(text(),'3')] | //text()[.='3']/parent::button
${LOC_QUALIDADE_SONO_4}    xpath=//button[contains(text(),'4')] | //text()[.='4']/parent::button
${LOC_QUALIDADE_SONO_5}    xpath=//button[contains(text(),'5')] | //text()[.='5']/parent::button
${LOC_ESTADO_EMOCIONAL_TITULO} xpath=//text()[contains(.,'Estado emocional')] | //text()[contains(.,'estado emocional')]
${LOC_HUMOR_ESTAVEL}       xpath=//button[contains(text(),'Estável')] | //text()[contains(.,'Estável')]/parent::button
${LOC_HUMOR_ANSIOSO}       xpath=//button[contains(text(),'Ansioso')] | //text()[contains(.,'Ansioso')]/parent::button
${LOC_HUMOR_TRISTE}        xpath=//button[contains(text(),'Triste')] | //text()[contains(.,'Triste')]/parent::button
${LOC_HUMOR_IRRITADO}      xpath=//button[contains(text(),'Irritado')] | //text()[contains(.,'Irritado')]/parent::button
${LOC_HUMOR_OUTRO}         xpath=//button[contains(text(),'Outro')] | //text()[contains(.,'Outro')]/parent::button
${LOC_BTN_SALVAR_REGISTRO} xpath=//button[contains(text(),'Salvar registro')] | //text()[contains(.,'Salvar registro')]/parent::button
${LOC_SEM_REGISTROS}       xpath=//text()[contains(.,'Sem registros ainda')] | //text()[contains(.,'sem registros ainda')] | //text()[contains(.,'Preencha o formulário acima')]
${LOC_HUMOR_SELECT}        css=select[name="humor"]

# ===== LOCATORS DE PERFIL =====
${LOC_PERFIL_TAB}          xpath=//a[contains(text(),'Perfil')] | //button[contains(text(),'Perfil')]
${LOC_TITULO_PERFIL}       xpath=//text()[contains(.,'Perfil')] | //h1[contains(text(),'Perfil')]
${LOC_SUBTITULO_PERFIL}    xpath=//text()[contains(.,'Gerencie suas informações')] | //text()[contains(.,'gerencie suas informações')]
${LOC_BTN_EDITAR_PERFIL}   xpath=//button[contains(text(),'Editar Perfil')] | //text()[contains(.,'Editar Perfil')]/parent::button | //text()[contains(.,'Editar Perfil')]/parent::*
${LOC_NOME_PERFIL}         xpath=//text()[contains(.,'Miguel')] | //text()[contains(.,'miguel@gmail.com')]/preceding-sibling::text()[1] | css=[data-testid="user-name"]
${LOC_EMAIL_PERFIL}        xpath=//text()[contains(.,'miguel@gmail.com')] | css=[data-testid="user-email"]
${LOC_FOTO_PERFIL}         css=[data-testid="user-photo"],css=img[alt*="perfil" i]
${LOC_ICONE_PERFIL}        css=svg[data-icon="person-circle"],css=i[class*="person"]

# ===== LOCATORS DE PACIENTES (Psicólogo) =====
${LOC_PACIENTES_TAB}       xpath=//a[contains(text(),'Pacientes')] | //button[contains(text(),'Pacientes')]
${LOC_LISTA_PACIENTES}     css=[data-testid="pacientes-list"]
${LOC_CARD_PACIENTE}       css=[data-testid="paciente-card"]
${LOC_BTN_VER_PACIENTE}    xpath=//button[contains(text(),'Ver paciente')]

# ===== LOCATORS DE SOLICITAÇÕES (Psicólogo) =====
${LOC_SOLICITACOES_TAB}    xpath=//a[contains(text(),'Solicitações')] | //button[contains(text(),'Solicit')]
${LOC_LISTA_SOLICITACOES}  css=[data-testid="solicitacoes-list"]
${LOC_BTN_ACEITAR_SOLICITACAO} xpath=//button[contains(text(),'Aceitar')]
${LOC_BTN_RECUSAR_SOLICITACAO} xpath=//button[contains(text(),'Recusar')]

# ===== LOCATORS DE NOTAS DE SESSÕES =====
${LOC_NOTAS_SESSOES_TAB}   xpath=//a[contains(text(),'Notas')] | //button[contains(text(),'Notas')]
${LOC_LISTA_NOTAS}         css=[data-testid="notas-list"]
${LOC_BTN_NOVA_NOTA}       xpath=//button[contains(text(),'Nova nota')]
${LOC_TITULO_NOTA}         css=input[name="titulo"],css=input[placeholder*="Título" i]
${LOC_CONTEUDO_NOTA}       css=textarea[name="conteudo"]

# ===== LOCATORS DE ADMIN =====
${LOC_ADMIN_DASHBOARD}     css=[data-testid="admin-dashboard"]
${LOC_ADMIN_USUARIOS}      xpath=//a[contains(text(),'Usuários')] | //button[contains(text(),'Usuários')]
${LOC_ADMIN_AGENDAMENTOS}  xpath=//a[contains(text(),'Agendamentos')] | //button[contains(text(),'Agendamentos')]
${LOC_BTN_EDITAR_USUARIO}  xpath=//button[contains(text(),'Editar')]
${LOC_BTN_EXCLUIR_USUARIO} xpath=//button[contains(text(),'Excluir')]
${LOC_CONFIRMAR_EXCLUSAO}  xpath=//button[contains(text(),'Confirmar')] | //button[contains(text(),'Sim')]

# ===== LOCATORS DE EMERGÊNCIAS =====
${LOC_EMERGENCIAS_TAB}     xpath=//a[contains(text(),'Emergências')] | //button[contains(text(),'Emergência')]
${LOC_TITULO_EMERGENCIAS}  xpath=//text()[contains(.,'Emergências')] | //h1[contains(text(),'Emergências')]
${LOC_SUBTITULO_EMERGENCIAS} xpath=//text()[contains(.,'Ajuda imediata e suporte')] | //text()[contains(.,'ajuda imediata')]
${LOC_TITULO_EMERGENCIA_PSICOLOGICA} xpath=//text()[contains(.,'Emergência Psicológica')] | //h2[contains(text(),'Emergência')]
${LOC_DESCRICAO_EMERGENCIA} xpath=//text()[contains(.,'Se você está passando por uma crise')] | //text()[contains(.,'CVV')] | //text()[contains(.,'Centro de Valorização da Vida')]
${LOC_BTN_LIGAR_188}       xpath=//button[contains(text(),'Ligar para 188')] | //text()[contains(.,'Ligar para 188')]/parent::button | //text()[contains(.,'188')]/parent::button
${LOC_BTN_EMERGENCIA}      xpath=//button[contains(text(),'Emergência')] | //button[contains(text(),'Preciso de ajuda')]

# ===== LOCATORS GENÉRICOS =====
${LOC_LOADING}             css=[data-testid="loading"],css=[aria-busy="true"]
${LOC_MENSAGEM_ERRO}       css=[role="alert"],css=[data-testid="error-message"]
${LOC_MENSAGEM_SUCESSO}    css=[role="status"],css=[data-testid="success-message"]
${LOC_MODAL}               css=[role="dialog"],css=[data-testid="modal"]
${LOC_BTN_FECHAR_MODAL}    css=button[aria-label="Close"],xpath=//button[contains(text(),'Fechar')]
${LOC_BTN_CONFIRMAR}       xpath=//button[contains(text(),'Confirmar')]
${LOC_BTN_CANCELAR_MODAL}  xpath=//button[contains(text(),'Cancelar')]

