*** Settings ***
Library           Selenium2Library
Library           Collections
Resource           loginKeywords.robot

*** Test Cases ***
Sort products Z to A
    Login To Sauce Demo
    Click Element    class=product_sort_container
    Sort products Price low to high  
    ${productNames}=    Get All products
    Verify Price high to low sorting    ${productNames}
    Sleep    2s    
    Close Browser

*** Keywords ***
Sort products A to Z
    Click Element    //*[@id="header_container"]/div[2]/div/span/select/option[1]  

*** Keywords ***
Sort products Price low to high
    Click Element    //*[@id="header_container"]/div[2]/div/span/select/option[3]

*** Keywords ***
Sort products Price high to low
    Click Element    //*[@id="header_container"]/div[2]/div/span/select/option[4]

*** Keywords ***
Sort products Z to A
    Click Element    //*[@id="header_container"]/div[2]/div/span/select/option[2]

*** Keywords ***
Get All products
    ${products}=    Create List
    @{produtElement} =    Get WebElements    class=inventory_item_price
    FOR    ${element}    IN    @{produtElement}
        ${productName}=    Get Text    ${element}
        Append To List    ${products}    ${productName}
    END
    RETURN    ${products}
    
*** Keywords ***
Verify Z to A sorting
    [Arguments]    ${productNames}
    ${lenght}=    Get Length    ${productNames}
    FOR    ${index}    IN RANGE    0    ${lenght}-1
        ${current}=    Get From List    ${productNames}    ${index}
        ${next}=    Get From List    ${productNames}    ${index+1}
        Should Be True    '${current}' >= '${next}' products not in Z to A  order
    END


*** Keywords ***
Verify A to Z sorting
    [Arguments]    ${productNames}
    ${lenght}=    Get Length    ${productNames}
    FOR    ${index}    IN RANGE    0    ${lenght}-1
        ${current}=    Get From List    ${productNames}    ${index}
        ${next}=    Get From List    ${productNames}    ${index+1}
        Should Be True    '${current}' >= '${next}' products not in A to Z  order
    END

*** Keywords ***
Verify Price low to high sorting
    [Arguments]    ${productPrices}
    ${lenght}=    Get Length    ${productPrices}
    FOR    ${index}    IN RANGE    0    ${lenght}-1
        ${current}=    Get From List    ${productPrices}    ${index}
        ${next}=    Get From List    ${productPrices}    ${index+1}
        Should Be True    '${current}' <= '${next}' products not in low to high order
    END

*** Keywords ***
Verify Price high to low sorting
    [Arguments]    ${productPrices}
    ${lenght}=    Get Length    ${productPrices}
    FOR    ${index}    IN RANGE    0    ${lenght}-1
        ${current}=    Get From List    ${productPrices}    ${index}
        ${next}=    Get From List    ${productPrices}    ${index+1}
        Should Be True    '${current}' >= '${next}' products not in high to low order
    END

