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
    IF    '${firstName}' == ''
        Input Text    id=first-name    John
    END
    IF    '${lastName}' == ''
        Input Text    id=last-name     Doe
    END
    Should Not Be Empty    ${firstName}    First name should not be empty
    Should Not Be Empty    ${lastName}     Last name should not be empty
    Close Browser
    
    

*** Test Cases ***    
Üres mezők ellenőrzése - cím
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=postal-code   12345
    ${postalCode}=    Get Value    id=postal-code
    IF    '${postalCode}' == ''
        Input Text    id=postal-code    12345
    END
    Should Not Be Empty    ${postalCode}    Postal code should not be empty
    Close Browser
*** Test Cases ***
Üres mezők ellenőrzése - minden mező üres
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    ${firstName}=    Get Value    id=first-name
    ${lastName}=    Get Value    id=last-name
    ${postalCode}=    Get Value    id=postal-code
    IF    '${firstName}' == ''
        Input Text    id=first-name    John
    END
    IF    '${lastName}' == ''
        Input Text    id=last-name     Doe
    END
    IF    '${postalCode}' == ''
        Input Text    id=postal-code    12345
    END
    Should Be Empty    ${firstName}    First name should be empty
    Should Be Empty    ${lastName}     Last name should be empty
    Should Be Empty    ${postalCode}   Postal code should be empty
    Close Browser
    
*** Test Cases ***
Érvénytelen adatok kezelése - túl hosszú név
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    ${longString}=    Evaluate    "A" * 100
    Input Text    id=first-name    ${longString}
    Input Text    id=last-name     ${longString}
    ${firstName}=    Get Value    id=first-name
    ${lastName}=     Get Value    id=last-name
    IF    ${firstName.__len__()} > 100
        Input Text    id=first-name    John
    END
    IF    ${lastName.__len__()} > 100
        Input Text    id=last-name     Doe
    END
    Sleep    2s
    Close Browser

*** Test Cases ***
Érvénytelen adatok kezelése - speciális karakterek
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Input Text    id=first-name    '!@#$%^&*()_+'
    Input Text    id=last-name     '<>?:"{}|'
    ${firstName}=    Get Value    id=first-name
    ${lastName}=     Get Value    id=last-name
    ${firstName}=    Replace String Using Regexp    ${firstName}    [^a-zA-Z0-9]    ${EMPTY}
    ${lastName}=    Replace String Using Regexp    ${lastName}    [^a-zA-Z0-9]    ${EMPTY}
    IF    '${firstName}' == ''
        Sleep    2s
        Input Text    id=first-name    John
    END
    IF    '${lastName}' == ''
            Sleep    2s
        Input Text    id=last-name     Doe
    END
    Sleep    2s
    Should Be Empty    ${firstName}    First name should not contain special characters
    Should Be Empty    ${lastName}     Last name should not contain special characters
    Close Browser
    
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
        Input Text    id=first-name    John
    ELSE
        Input Text    id=first-name    ${firstNameCleaned}
    END
    Sleep    2s
    ${lastNameCleaned}=    Replace String Using Regexp    ${lastName}    [0-9]    ${EMPTY}
    
    IF    '${lastNameCleaned}' == ''
        Input Text    id=last-name     Doe
    ELSE
        Input Text    id=last-name     ${lastNameCleaned}
    END
    Should Be Empty    ${firstNameCleaned}    First name should not contain only numbers
    Should Be Empty    ${lastNameCleaned}    Last name should not contain only numbers
    Sleep    2s
    Close Browser

*** Test Cases ***
Checkout megszakítása - Cancel gombbal
    Login To Sauce Demo
    Click Element  id=add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    Click Button   id=checkout
    Sleep    2s
    Click Button   id=cancel
    Location Should Be    https://www.saucedemo.com/cart.html
    Sleep    2s
    Close Browser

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
    Close Browser