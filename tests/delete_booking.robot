*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot
Resource    ../resources/api_keywords.robot
Suite Setup    Check API Health

*** Test Cases ***

Booking - DeleteBooking
    [Documentation]    Deletes a booking from the API. Requires an authorization token to be set in the header or a Basic auth header.
    [Tags]    REGRESSION

    # Step 1: Create a booking
    ${booking_id}=    Create Booking
    # Step 2: Retrieve the auth token
    ${token}=    Get Token
    # Step 3: Set the auth token in the headers
    ${headers}=    Create Dictionary    Cookie=token=${token}
    # Step 4: Call DELETE endpoint and validate that the booking was deleted
    Delete Booking    ${booking_id}    ${headers}    