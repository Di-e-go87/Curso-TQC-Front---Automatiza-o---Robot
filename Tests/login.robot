*** Settings ***
Documentation    Teste de login da API
Library    RequestsLibrary
Resource   ../Resources/keywords_company.robot  
Resource   ../Resources/variables.robot         

*** Test Cases ***
Validar Login
    Realizar Login