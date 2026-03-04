*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot
Resource    ../resources/api_keywords.robot
Suite Setup    Check API Health 

*** Test Cases ***

Test Branch