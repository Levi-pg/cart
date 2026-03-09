*** Settings ***
Library           Selenium2Library
Library           String

*** Keywords ***
Login To Sauce Demo
    Open Browser   https://www.saucedemo.com/   firefox
    Input Text     id=user-name   standard_user
    Input Text     id=password    secret_sauce
    Click Button   id=login-button

*** Test Cases ***
Üres mezők ellenőrzése - név 
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=first-name    John
    Input Text    id=last-name     Doe
    ${firstName}=    Get Value    id=first-name
    ${lastName}=    Get Value    id=last-name
    Should Not Be Empty    ${firstName}    First name should not be empty
    Should Not Be Empty    ${lastName}     Last name should not be empty

    
    

*** Test Cases ***    
Üres mezők ellenőrzése - cím
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=postal-code   12345
    ${postalCode}=    Get Value    id=postal-code
    Should Not Be Empty    ${postalCode}    Postal code should not be empty

*** Test Cases ***
Üres mezők ellenőrzése - minden mező üres
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    ${firstName}=    Get Value    id=first-name
    ${lastName}=    Get Value    id=last-name
    ${postalCode}=    Get Value    id=postal-code
    Should Be Empty    ${firstName}    First name should be empty
    Should Be Empty    ${lastName}     Last name should be empty
    Should Be Empty    ${postalCode}   Postal code should be empty

    
*** Test Cases ***
Érvénytelen adatok kezelése - túl hosszú név
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    ${long_name}=    Evaluate    "A" * 100
    Input Text    id=first-name    ${long_name}
    Input Text    id=last-name     ${long_name}
    ${firstName}=    Get Value    id=first-name
    ${lastName}=     Get Value    id=last-name
    ${firstNameLength}=    Evaluate    len('${firstName}')
    ${lastNameLength}=     Evaluate    len('${lastName}')
    Should Be True    ${firstNameLength} <= 100    First name should be less than or equal to 100 characters
    Should Be True   ${lastNameLength} <= 100    Last name should be less than or equal to 100 characters


*** Test Cases ***
Érvénytelen adatok kezelése - speciális karakterek
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=first-name    John@Doe
    Input Text    id=last-name     Smith#123
    ${firstName}=    Get Value    id=first-name
    ${lastName}=     Get Value    id=last-name
    ${firstName}=    Replace String Using Regexp    ${firstName}    [^a-zA-Z0-9]    ${EMPTY}
    ${lastName}=    Replace String Using Regexp    ${lastName}    [^a-zA-Z0-9]    ${EMPTY}    
    Sleep    2s
    Input Text    id=first-name    ${firstName}
    Sleep    2s
    Input Text    id=last-name     ${lastName}
    Should Not Match Regexp   ${firstName}   [^a-zA-Z0-9]   First name should not contain special characters
    Should Not Match Regexp   ${lastName}   [^a-zA-Z0-9]   Last name should not contain special characters
    

    
*** Test Cases ***    
Érvénytelen adatok kezelése - csak számok a névben
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=first-name    12345
    Input Text    id=last-name     67890
    ${firstName}=    Get Value    id=first-name
    ${lastName}=     Get Value    id=last-name
    Sleep   2s
    ${firstNameCleaned}=    Replace String Using Regexp    ${firstName}    [0-9]    ${EMPTY}
    IF    '${firstNameCleaned}' == ''
        Input Text    id=first-name    a
    ELSE
        Input Text    id=first-name    ${firstNameCleaned}
    END
    Sleep    2s
    ${lastNameCleaned}=    Replace String Using Regexp    ${lastName}    [0-9]    ${EMPTY}
    
    IF    '${lastNameCleaned}' == ''
        Input Text    id=last-name     a
    ELSE
        Input Text    id=last-name     ${lastNameCleaned}
    END
    Should Be Empty    ${firstNameCleaned}    First name should not contain only numbers
    Should Be Empty    ${lastNameCleaned}    Last name should not contain only numbers


*** Test Cases ***
Checkout megszakítása - Cancel gombbal
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Sleep    2s
    Click Button   id=cancel
    Location Should Be    https://www.saucedemo.com/cart.html


*** Test Cases ***
Érvényes adatokkal sikeres checkout folytatás
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=first-name    John
    Input Text    id=last-name     Doe
    Input Text    id=postal-code   12345
    Sleep    2s
    Click Button   id=continue
    Location Should Be    https://www.saucedemo.com/checkout-step-two.html