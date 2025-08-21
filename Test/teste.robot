*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${URL}                      https://shogun.qacoders.dev.br/login
${EMAIL}                    sysadmin@qacoders.com
${PASSWORD}                 1234@Test
${BOTAO_ENTRAR}             id=login
${CAMPO_CENTRO_CUSTO}       id=Centro de Custo
${CAMPO_NOME_DEPTO}         id=departmentName
${BOTAO_SALVAR}             id=save
${BOTAO_CANCELAR}           id=cancelar

*** Keywords ***
Abrir Site
    Open Browser    ${URL}    edge
    Maximize Browser Window
    Sleep   1s

Login Sistema
    Preencher Email E Senha
    Clicar No Botao Entrar

Preencher Email E Senha
    Input Text    id=email         ${EMAIL}
    Input Text    id=password      ${PASSWORD}

Clicar No Botao Entrar
    Click Button    ${BOTAO_ENTRAR}
    Sleep    2s

Acessar Cadastro Departamento
    Clicar em Cadastros
    Criar Departamento
    Novo Cadastro

Clicar em Cadastros
    Wait Until Element Is Visible    xpath=//span[normalize-space(text())='Cadastros']    30s
    Click Element    xpath=//span[normalize-space(text())='Cadastros']
    Sleep   1s

Criar Departamento
    Wait Until Element Is Visible     id=Departamento   40s
    Click Element                     id=Departamento
    Sleep   2s

Novo Cadastro
    Wait Until Element Is Visible     xpath=//button[@id="Novo Cadastro"]    40s
    Click Element                     xpath=//button[@id="Novo Cadastro"]
    Sleep   2s

Preencher Nome Departamento
    [Arguments]    ${texto}
    Wait Until Element Is Visible    ${CAMPO_NOME_DEPTO}    20s
    Input Text    ${CAMPO_NOME_DEPTO}    ${texto}

Preencher Nome Aleatorio
    ${rand}=    Generate Random String    5    ABCDEFGHIJKLMNOPQRSTUVWXYZ
    ${nome}=    Set Variable    Operações ${rand}
    Preencher Nome Departamento    ${nome}
    Log    Nome gerado: ${nome}

Selecionar Centro de Custo
    [Arguments]    ${label}
    Wait Until Element Is Visible    ${CAMPO_CENTRO_CUSTO}    20s
    Select From List By Label    ${CAMPO_CENTRO_CUSTO}    ${label}

Salvar Cadastro
    Click Button    ${BOTAO_SALVAR}
    Sleep   2s

Cancelar Cadastro
    Click Button    ${BOTAO_CANCELAR}
    Sleep   1s

Confirmar Cancelamento
    [Arguments]    ${opcao}
    # opcao pode ser "Sim" ou "Não"
    Click Button    xpath=//button[normalize-space(text())='${opcao}']
    Sleep   1s

Validar Mensagem
    [Arguments]    ${mensagem}
    Page Should Contain    ${mensagem}
    Sleep   1s

*** Test Cases ***
# --- Caminho feliz ---
Criar Departamento Válido
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Preencher Nome Aleatorio
    Selecionar Centro de Custo    Saude
    Salvar Cadastro
    Validar Mensagem    Cadastro realizado com sucesso.
    [Teardown]  Close Browser

# --- Exceções Nome Departamento ---
Nome Departamento Obrigatório
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    # Não preencher
    Salvar Cadastro
    Validar Mensagem    O input Nome do departamento é obrigatório.
    [Teardown]  Close Browser

Nome Departamento Muito Curto
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Preencher Nome Departamento    A
    Salvar Cadastro
    Validar Mensagem    mínimo 2 caracteres
    [Teardown]  Close Browser

Nome Departamento Muito Longo
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    ${texto}=    Generate Random String    51    ABCDEFGHIJKLMNOPQRSTUVWXYZ
    Preencher Nome Departamento    ${texto}
    Salvar Cadastro
    Validar Mensagem    Erro: O texto deve conter no máximo [50] caracteres.
    [Teardown]  Close Browser

# --- Exceções Centro de Custo ---
Centro de Custo Obrigatório
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Preencher Nome Aleatorio
    Salvar Cadastro
    Validar Mensagem    O input Centro de custo é obrigatório.
    [Teardown]  Close Browser

Centro de Custo SelectBox Default
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Select From List By Index    ${CAMPO_CENTRO_CUSTO}    0
    ${texto}=    Get Selected List Label    ${CAMPO_CENTRO_CUSTO}
    Should Be Equal    ${texto}    Selecione um centro de custo
    [Teardown]  Close Browser

# --- Exceções Cancelar ---
Cancelar Cadastro Sim
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Preencher Nome Aleatorio
    Selecionar Centro de Custo    Saude
    Cancelar Cadastro
    Validar Mensagem    Os registros alterados serão perdidos, deseja continuar?
    Confirmar Cancelamento    Sim
    Validar Mensagem    Lista de Departamentos
    [Teardown]  Close Browser

Cancelar Cadastro Não
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Preencher Nome Aleatorio
    Selecionar Centro de Custo    Saude
    Cancelar Cadastro
    Validar Mensagem    Os registros alterados serão perdidos, deseja continuar?
    Confirmar Cancelamento    Não
    Element Should Contain    ${CAMPO_NOME_DEPTO}    Operações
    [Teardown]  Close Browser

Cancelar Cadastro Modal Genérico
    Abrir Site
    Login Sistema
    Acessar Cadastro Departamento
    Cancelar Cadastro
    Validar Mensagem    Se você sair sem salvar, todos os dados serão perdidos, deseja cancelar?
    [Teardown]  Close Browser