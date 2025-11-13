*** Settings ***
Documentation    Keywords para envio de relatórios por email
Library          Process
Resource         ../config.robot

*** Variables ***
${EMAIL_TO}              victor.ghion2@gmail.com
${EMAIL_FROM}            victor.ghion2@gmail.com
${EMAIL_PYTHON_SCRIPT}   ${CURDIR}/email_config.py

*** Keywords ***
Enviar Relatorio Por Email
    [Documentation]    Envia relatório de testes por email
    [Arguments]    ${email_password}=${EMPTY}
    
    ${report_path}=    Set Variable    ${OUTPUT_DIR}/report.html
    ${log_path}=       Set Variable    ${OUTPUT_DIR}/log.html
    ${output_path}=    Set Variable    ${OUTPUT_DIR}/output.xml
    
    ${password}=    Set Variable If    '${email_password}' != '${EMPTY}'    ${email_password}    %{EMAIL_PASSWORD}
    
    ${result}=    Run Process    python    ${EMAIL_PYTHON_SCRIPT}    ${report_path}    ${log_path}    ${output_path}    ${password}
    ...    shell=True
    
    Log    ${result.stdout}
    IF    ${result.rc} != 0
        Log    ${result.stderr}    level=ERROR
    END
    
    [Return]    ${result.rc} == 0

