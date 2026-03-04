*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot
Resource    ../resources/api_keywords.robot
Suite Setup    Check API Health

*** Test Cases ***

Booking - UpdateBooking
    [Documentation]    Updates a current booking.
    [Tags]    REGRESSION
    
    # Step 1: Create a booking
    ${booking_id}=    Create Booking
    # Step 2: Create an authenticated session with username/password
    Create Authenticated Session
    # Step 3: Creates a new auth token to use for access to the PUT request
    ${token}=    Get Token
    # Step 4: Pass the token in the headers
    ${headers}=    Create Dictionary    Cookie=token=${token}
    # Step 5: Call PUT request and validate the response
    Update Booking    ${booking_id}    ${headers} 

    

 

