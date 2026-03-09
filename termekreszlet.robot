*** Settings ***
Library           Selenium2Library

*** Keywords ***
Login To Sauce Demo
    Open Browser   https://www.saucedemo.com/   firefox
    Input Text     id=user-name   standard_user
    Input Text     id=password    secret_sauce
    Click Button   id=login-button


*** Test Cases ***
Termék megnyitása - név alapján url változik-e
    Login To Sauce Demo
    Click Element  xpath=//div[@class='inventory_item'][1]//a
    Location Should Contain    /inventory-item.html?id=4

    


    

    
*** Test Cases ***
Termék oldal megnyitása - kép alapján
    Login To Sauce Demo
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Location Should Contain    /inventory-item.html?id=4

*** Test Cases ***
Termék információk ellenőrzése - név eltárolása és ellenőrzése
    Login To Sauce Demo
    ${productName}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[2]/div[1]/a/div
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Page Should Contain    ${productName}
    
    
*** Test Cases ***    
Termék információk ellenőrzése - ár (ugyaz-e?)
    Login To Sauce Demo
    ${productPrice}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[2]/div[2]/div
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Page Should Contain    ${productPrice}
*** Test Cases ***
Termék információk ellenőrzése - leírás
    Login To Sauce Demo
    ${productDescription}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[2]/div[1]/div
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Page Should Contain    ${productDescription}
*** Test Cases ***
Termék információk ellenőrzése - kép
    Login To Sauce Demo
    ${productIMG}=    Get Text    xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Page Should Contain   ${productIMG}

*** Test Cases ***
Vissza navigáció - Back to products gomb
    Login To Sauce Demo
    Click Element  xpath=/html/body/div/div/div/div[2]/div/div/div/div[1]/div[1]/a/img
    Sleep    2s
    Click Element  id=back-to-products
    Location Should Be    https://www.saucedemo.com/inventory.html