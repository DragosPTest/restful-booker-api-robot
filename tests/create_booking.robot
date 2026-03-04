*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot
Resource    ../resources/api_keywords.robot
Suite Setup    Check API Health

*** Test Cases ***

Booking - CreateBooking    
    [Documentation]    Creates a new booking in the API.
    [Tags]    REGRESSION
    
    # Step 1: Validate that the booking is successfully created
    ${booking_id}=    Create Booking
    

 