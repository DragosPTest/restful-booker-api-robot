*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot
Resource    ../resources/api_keywords.robot
Suite Setup    Check API Health 

*** Variables ***
${token}
${booking_id}

*** Test Cases ***
    [Documentation]    This suite validates positive and negative scenarios for authentication/token creation - POST/https://restful-booker.herokuapp.com/auth

Auth - CreateToken using username and password
    [Documentation]    Creates an auth token with using username and password.
    [Tags]    REGRESSION

    # Step 1: Successfully creates a token with username and pass
    ${token}=    Get Token

Auth - Missing password
    [Documentation]    Returns a "Bad Credentials" message when the password is not provided.
    [Tags]    REGRESSION

    # Step 1: Returns an incorrect credentials message and no token is generated
    Get Token With Missing Password

Auth - Missing username
    [Documentation]    Returns a "Bad Credentials" message when the username is not provided.
    [Tags]    REGRESSION

    # Step 1: Returns an incorrect credentials message and no token is generated
    Get Token With Missing Username

Auth - Missing username and password
    [Documentation]    Returns a "Bad Credentials" message when the username and password are not provided.
    [Tags]    REGRESSION

    # Step 1: Returns an incorrect credentials message and no token is generated
    Get Token With Missing Credentials



    


    
       
    
         









    






    



              

        

