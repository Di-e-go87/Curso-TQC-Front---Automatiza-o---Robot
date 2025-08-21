*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${URL}                      https://shogun.qacoders.dev.br/login
${EMAIL}                    sysadmin@qacoders.com
${PASSWORD}                 1234@Test
${BOTAO_ENTRAR}             id=login
${CAMPO_CENTRO_CUSTO}       xpath=//input[@id='costCentername']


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

Criar Departamento
    Wait Until Element Is Visible     id=Departamento   40s
    Click Element                     id=Departamento
    Sleep   2s

Novo Cadastro
    Wait Until Element Is Visible     xpath=//button[@id="Novo Cadastro"]    40s
    Click Element                     xpath=//button[@id="Novo Cadastro"]
    Sleep   2s

Nome Departamento
    ${rand}=    Generate Random String    5    ABCDEFGHIJKLMNOPQRSTUVWXYZ
    ${nome}=    Set Variable    Operações ${rand}
    Wait Until Element Is Visible    id=departmentName  30s
    Click Element    id=departmentName 
    Input Text       id=departmentName     ${nome}
    Log    Nome gerado: ${nome}
    Sleep    1s

Selecionar Centro de Custo
     Wait Until Element Is Visible    id=Centro de Custo    20s
     Select From List By Label        id=Centro de Custo    Saude

Salvar Cadastro
    Click Element    xpath=//button[@id="save"]
    Sleep   2s 

*** Test Cases ***
Cenário 1:Criar Departamento
    Abrir Site
    Preencher Email E Senha
    Clicar No Botao Entrar
    Clicar em Cadastros
    Criar Departamento
    Novo Cadastro
    Nome Departamento
    Selecionar Centro de Custo
    Salvar Cadastro
    [Teardown]  Close Browser