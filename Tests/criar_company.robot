*** Settings ***
Documentation      Testes criação de company com Sucesso e Casos de Excessão
Resource    ../Resources/keywords_company.robot
Resource    ../Resources/variables.robot
Library     RequestsLibrary
Library     String
Library     Collections
Library     OperatingSystem
Library     BuiltIn


*** Test Cases ***
Criar nova empresa com Sucesso (201)
    ${token}=    Realizar Login
    Criar Sessao Autenticada    ${token}
    ${dados}=    Gerar Dados Empresa Valida
    Enviar Dados da Empresa    ${dados}
    Log To Console    Empresa cadastrada com sucesso.

Teste - Criar Company - Sem Token (403)
    Criar Sessao Sem Autenticacao
    ${dados}=    Gerar Dados Empresa Valida
    Enviar Dados da Empresa Esperando Falha 403    ${dados}
    Log To Console    No token provided.

Teste - Criar Company - Nome em Branco (400)
    ${token}=    Realizar Login
    Criar Sessao Autenticada    ${token}
    ${dados}=    Gerar Dados Empresa Valida
    Set To Dictionary    ${dados}    corporateName=  
    Enviar Dados da Empresa Esperando 400    ${dados}
    Log To Console    O campo 'Nome da empresa' é obrigatório.

Teste - Criar Company - Nome Acima de 100 Caracteres (400)
    ${token}=    Realizar Login
    Criar Sessao Autenticada    ${token}
    ${dados}=    Gerar Dados Empresa Valida
    ${nome_longo}=    Evaluate    'A' * 101
    Set To Dictionary    ${dados}    corporateName=${nome_longo}
    Enviar Dados da Empresa Esperando 400    ${dados}
    Log To Console    O campo 'Nome da empresa' deve ter no máximo 100 caracteres.

Teste - Criar Company - Campo CNPJ Vazio (400)
    ${token}=    Realizar Login
    Criar Sessao Autenticada    ${token}
    ${dados}=    Gerar Dados Empresa Valida
    Set To Dictionary    ${dados}    registerCompany=
    Enviar Dados da Empresa Esperando 400    ${dados}
    Log To Console    O campo 'CNPJ' da empresa é obrigatório.

