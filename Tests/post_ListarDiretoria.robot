*** Settings ***
Documentation      Pegar Token

Library  RequestsLibrary
Library  String
Library  Collections
Resource    ../Resources/keywords_login.robot

*** Variables ***
${baseUrl}    https://api-shogun.qacoders.dev.br/api/   

*** Test Cases ***
Validar Login
    Realizar Login 

Listar Diretoria    
    Listar Diretoria 

*** Keywords ***


Realizar Login
     ${body}=    Create Dictionary
    ...    mail=sysadmin@qacoders.com
    ...    password=1234@Test
    Criar Sessao
    ${resposta}=    POST On Session    alias=develop     url=/login    json=${body}
    Status Should Be    200    ${resposta}
    ${token}=    Set Variable    ${resposta.json()["token"]}
    RETURN    ${token}     

Pegar Token
    ${body}=    Create Dictionary
    ...      mail=sysadmin@qacoders.com
    ...      password=1234@Test  
     
    ${resposta}=    POST On Session    alias=develop    url=/login    json=${body} 
    RETURN    ${resposta.json()["token"]}    

    

Listar Diretoria
    ${token}    Pegar token
    ${resposta}    GET On Session    alias=develop    url=/board?token=${token}
    Status Should Be       200    ${resposta}
    

    
    

    

    