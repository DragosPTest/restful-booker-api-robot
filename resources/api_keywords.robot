*** Settings ***
Library    Collections
Library    RequestsLibrary
Resource    ../resources/variables.robot

*** Keywords ***

Check API Health
    Wait Until Keyword Succeeds    3 times    2 seconds    Ping API

Ping API
    ${get_health}=    GET    ${base_url}/ping    expected_status=201
    Status Should Be    201    ${get_health}

Create Authenticated Session
    ${auth}=    Create List    ${username}    ${password}

    Create Session    mysession    ${base_url}    auth=${auth}

Get Token
    ${post_auth}=    Create Dictionary    username=admin    password=password123
    
    ${response}=    POST    ${base_url}/auth    json=${post_auth}    expected_status=200
    Dictionary Should Contain Key    ${response.json()}    token
    
    ${token}=    Get From Dictionary    ${response.json()}    token       
    RETURN    ${token}

Get Token With Missing Password
    ${post_auth}=    Create Dictionary    username=admin        
    
    ${response}=    POST    ${base_url}/auth    json=${post_auth}    expected_status=200
    Status Should Be    200    ${response}
    
    ${reason}=    Get From Dictionary    ${response.json()}    reason
    Should Be Equal    ${response.json()}[reason]    Bad credentials        

Get Token With Missing Username
    ${post_auth}=    Create Dictionary    password=password123        
    
    ${response}=    POST    ${base_url}/auth    json=${post_auth}    expected_status=200
    Status Should Be    200    ${response}
    
    ${reason}=    Get From Dictionary    ${response.json()}    reason
    Should Be Equal    ${response.json()}[reason]    Bad credentials     

Get Token With Missing Credentials
    ${post_auth}=    Create Dictionary            
    
    ${response}=    POST    ${base_url}/auth    json=${post_auth}    expected_status=200
    Status Should Be    200    ${response}
    
    ${reason}=    Get From Dictionary    ${response.json()}    reason
    Should Be Equal    ${response.json()}[reason]    Bad credentials       
        
Create Booking
    ${bookingdates}=    Create Dictionary
    ...    checkin=2018-01-01    
    ...    checkout=2019-01-01
    ${post_booking}=    Create Dictionary
    ...    firstname=Jim
    ...    lastname=Brown
    ...    totalprice=111
    ...    depositpaid=${True}
    ...    bookingdates=${bookingdates}
    ...    additionalneeds=Breakfast    
    ${response}=    POST    ${base_url}/booking    json=${post_booking}    expected_status=200    
             
    ${booking}=    Get From Dictionary    ${response.json()}    booking
    Should Be Equal    ${booking}[firstname]    Jim
    Should Be Equal    ${booking}[lastname]     Brown
    Should Be Equal As Integers    ${booking}[totalprice]    111
    Should Be True     ${booking}[depositpaid]
    Should Be Equal    ${booking}[additionalneeds]    Breakfast    
    
    ${dates}=    Get From Dictionary    ${booking}    bookingdates
    Should Be Equal    ${dates}[checkin]     2018-01-01
    Should Be Equal    ${dates}[checkout]    2019-01-01 
    
    Dictionary Should Contain Key    ${response.json()}    bookingid    
    ${booking_id}=    Get From Dictionary    ${response.json()}    bookingid
    RETURN    ${booking_id}

Update Booking
    [Arguments]    ${booking_id}    ${headers}
    ${bookingdates}=    Create Dictionary
    ...    checkin=2011-02-01
    ...    checkout=2011-02-01

    ${update_booking}=    Create Dictionary
    ...    firstname=Method
    ...    lastname=Man
    ...    totalprice=222
    ...    depositpaid=${False}
    ...    bookingdates=${bookingdates}
    ...    additionalneeds=Lunch    

    ${resp}=    PUT On Session    mysession    /booking/${booking_id}    json=${update_booking}    headers=${headers}
    Status Should Be    200    ${resp}

    ${firstname}=    Get From Dictionary    ${resp.json()}    firstname
    ${lastname}=     Get From Dictionary    ${resp.json()}    lastname
    ${totalprice}=   Get From Dictionary    ${resp.json()}    totalprice
    ${depositpaid}=  Get From Dictionary    ${resp.json()}    depositpaid
    ${needs}=        Get From Dictionary    ${resp.json()}    additionalneeds
    Should Be Equal    ${firstname}    Method
    Should Be Equal    ${lastname}     Man
    Should Be Equal As Integers    ${totalprice}    222
    Should Not Be True    ${depositpaid}
    Should Be Equal    ${needs}    Lunch

    ${dates}=    Get From Dictionary    ${resp.json()}    bookingdates
    ${checkin}=    Get From Dictionary    ${dates}    checkin
    ${checkout}=   Get From Dictionary    ${dates}    checkout
    Should Be Equal    ${checkin}    2011-02-01
    Should Be Equal    ${checkout}    2011-02-01
    
    ${dates}=    Get From Dictionary    ${resp.json()}    bookingdates
    ${checkin}=    Get From Dictionary    ${bookingdates}    checkin
    ${checkout}=   Get From Dictionary    ${bookingdates}    checkout
    Should Be Equal    ${checkin}    2011-02-01
    Should Be Equal    ${checkout}    2011-02-01

Delete Booking
    [Arguments]    ${booking_id}    ${headers}  
    ${delete_booking}=    DELETE    ${base_url}/booking/${booking_id}    headers=${headers}
    Status should be    201    ${delete_booking}      
    
    ${get_bookingId}=    GET    ${base_url}/booking/${booking_id}    expected_status=404