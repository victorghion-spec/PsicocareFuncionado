*** Settings ***
Documentation    Configurações globais do PsicoCare

*** Variables ***
${URL_FRONTEND}          http://localhost:8081
${URL_API}               http://localhost:3333
${BROWSER}               chrome
${TIMEOUT_MEDIO}         10s
${TIMEOUT_LONGO}         30s
${TIMEOUT_MUITO_LONGO}   60s

# Credenciais de Teste
# NOTA: As senhas estão hasheadas no banco, então use as senhas originais
# Baseado nos dados do banco, assumindo senha padrão: senha123
${EMAIL_PACIENTE_MIGUEL}    miguel@gmail.com
${SENHA_PACIENTE_MIGUEL}    senha123

${EMAIL_PACIENTE_ANA}       ana@gmail.com
${SENHA_PACIENTE_ANA}       senha123

${EMAIL_PSICOLOGO_TOP}      psico@gmail.com
${SENHA_PSICOLOGO_TOP}      senha123

${EMAIL_PSICOLOGO_2}        psico2@gmail.com
${SENHA_PSICOLOGO_2}        senha123

${EMAIL_ADMIN}              admin@psicocare.com
${SENHA_ADMIN}              admin123

# IDs esperados do banco
${ID_PACIENTE_MIGUEL}       1
${ID_PACIENTE_ANA}          3
${ID_PSICOLOGO_TOP}         1
${ID_PSICOLOGO_2}           2

