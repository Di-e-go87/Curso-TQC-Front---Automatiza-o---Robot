*** Settings ***
Resource    ../Resources/keywords_company.robot
Resource    ../Resources/variables.robot
Library     RequestsLibrary

*** Keywords ***

Criar Sessao Inicial
    ${headers}=    Create Dictionary    
    ...    accept=application/json    
    ...    Content-Type=application/json
    Create Session    develop    ${baseUrl}    headers=${headers}

Realizar Login
    ${body}=    Create Dictionary    
    ...    mail=sysadmin@qacoders.com    
    ...    password=1234@Test
    Criar Sessao Inicial
    ${resposta}=    POST On Session    develop    /login    json=${body}
    Status Should Be    200    ${resposta}
    ${token}=    Set Variable    ${resposta.json()["token"]}
    RETURN    ${token}

Criar Sessao Autenticada
    [Arguments]    ${token}
    ${headers}=    Create Dictionary    
    ...    accept=application/json    
    ...    Content-Type=application/json    
    ...    Authorization=${token}
    Create Session    develop    ${baseUrl}    headers=${headers}

Criar Sessao Sem Autenticacao
    ${headers}=    Create Dictionary    
    ...    accept=application/json    
    ...    Content-Type=application/json
    Create Session    develop_no_auth    ${baseUrl}    headers=${headers}

Gerar Dados Empresa Valida
    ${sufixo}=    Evaluate    str(random.randint(1000,9999))    random
    ${cnpj}=      Evaluate    '648572380001' + str(random.randint(10,99))    random
    ${email}=     Set Variable    empresa${sufixo}@teste.com
    ${telefone}=  Evaluate    '9' + ''.join([str(random.randint(0,9)) for _ in range(13)])    random
    ${empresa}=   Set Variable    Companhia Trem ${sufixo}

    &{dados}=     Create Dictionary
    ...    corporateName=${empresa}
    ...    registerCompany=${cnpj}
    ...    mail=${email}
    ...    matriz=Teste
    ...    responsibleContact=Pedro Jose
    ...    telephone=${telefone}
    ...    serviceDescription=Testes
    ...    address[0].zipCode=04777001
    ...    address[0].city=São Paulo
    ...    address[0].state=SP
    ...    address[0].district=Rua das Flores
    ...    address[0].street=Avenida Interlagos
    ...    address[0].number=4245879682
    ...    address[0].complement=de 4503 ao fim - lado ímpar
    ...    address[0].country=Brasil
    RETURN    ${dados}

Enviar Dados da Empresa
    [Arguments]    ${body}
    ${resposta}=    POST On Session    develop    /company/    json=${body}
    Status Should Be    201    ${resposta}
    ${mensagem}=    Convert To String    ${resposta.json()}
    Log To Console    Empresa criada com sucesso: ${mensagem}

Enviar Dados da Empresa Esperando Falha 403
    [Arguments]    ${body}
    ${resposta}=    POST On Session    develop_no_auth    /company/    json=${body}    expected_status=403
    Should Be Equal As Integers    ${resposta.status_code}    403
    ${mensagem}=    Convert To String    ${resposta.json()}
    Log To Console    Erro 403: ${mensagem}

Enviar Dados da Empresa Esperando 400
    [Arguments]    ${body}
    ${resposta}=    POST On Session    develop    /company/    json=${body}    expected_status=400
    Should Be Equal As Integers    ${resposta.status_code}    400
    ${mensagem}=    Convert To String    ${resposta.json()}
    Log To Console    Erro 400: ${mensagem}