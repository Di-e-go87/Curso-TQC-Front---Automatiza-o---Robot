*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${URL}                      https://shogun.qacoders.dev.br/login
${EMAIL}                    sysadmin@qacoders.com
${PASSWORD}                 1234@Test
${BOTAO_ENTRAR}             id=login
${CAMPO_CENTRO_CUSTO}       xpath=//input[@id='costCentername']
${DROPDOWN}                 id=Diretoria

*** Keywords ***
Abrir Site
    Open Browser    ${URL}    edge   
    Maximize Browser Window
    Sleep   1s

Preencher Email E Senha
    Input Text    id=email         ${EMAIL}
    Input Text    id=password      ${PASSWORD}
    
Clicar No Botao Entrar
    Click Button                    ${BOTAO_ENTRAR}
    Sleep    2s

Clicar em Cadastros
    Wait Until Element Is Visible    xpath=//span[normalize-space(text())='Cadastros']    30s
    Click Element                    xpath=//span[normalize-space(text())='Cadastros']
    Sleep   1s

Clicar Centro de Custo
    Wait Until Element Is Visible     id=Centro de Custo    40s
    Click Element                     id=Centro de Custo
    Sleep   3s

Novo Cadastro
    Wait Until Element Is Visible     xpath=//button[@id="Novo Cadastro"]    40s
    Click Element                     xpath=//button[@id="Novo Cadastro"]
    Sleep   2s

Nome Centro de Custo
    ${rand}=    Generate Random String    5    ABCDEFGHIJKLMNOPQRSTUVWXYZ
    ${nome}=    Set Variable    Operações ${rand}
    Wait Until Element Is Visible    id=costCentername    30s
    Click Element    id=costCentername
    Input Text       id=costCentername    ${nome}
    Log    Nome gerado: ${nome}
    Sleep    1s

Selecionar Diretoria
    Click Element    id=Diretoria
    Click Element    xpath=//select[@id="Diretoria"]/option[normalize-space(.)="Operações"]

Salvar Cadastro
    Click Element    xpath=//button[@id="save"]
    Sleep   2s 

*** Test Cases ***
Cenário 1:Cadastro de Centro de Custo
    Abrir Site
    Preencher Email E Senha
    Clicar No Botao Entrar
    Clicar em Cadastros
    Clicar Centro de Custo
    Novo Cadastro
    Nome Centro de Custo
    Selecionar Diretoria
    Salvar Cadastro
    [Teardown]  Close Browser
