# Kosár funkcionalitás
#     Több termék hozzáadása
#     Termék eltávolítása a kosárból
#     Kosár tartalmának ellenőrzése

*** Settings ***
Library           Selenium2Library

*** Keywords ***
Login To Sauce Demo
    Open Browser   https://www.saucedemo.com/   firefox
    Input Text     id=user-name   standard_user
    Input Text     id=password    secret_sauce
    Click Button   id=login-button

*** Keywords ***
Verify Cart Contents
    [Arguments]    ${expected_items}
    ${item.count}=    Get Element Count   class=cart_item
    Should Be Equal As Integers   ${item.count}  ${expected_items}
Add To Cart
    Click Element  id:add-to-cart-sauce-labs-backpack
    Click Element  id:add-to-cart-sauce-labs-bike-light
    Click Element  id=add-to-cart-sauce-labs-bolt-t-shirt

*** Test Cases ***
Add Multiple Items To Cart
    Login To Sauce Demo
    Add To Cart
    Element Text Should Be    class:shopping_cart_badge     3
    Click Element  class=shopping_cart_link
    Verify Cart Contents    3   
    # ${item.count}=    Get Element Count   class=cart_item
    # Should Be Equal As Integers   ${item.count}  3
    Page Should Contain    Sauce Labs Backpack
    Page Should Contain    Sauce Labs Bike Light
    Page Should Contain    Sauce Labs Bolt T-Shirt

    Sleep    2s
    Close Browser

Remove From Cart
    Login To Sauce Demo
    Add To Cart
    Click Element  class=shopping_cart_link
    Verify Cart Contents    3   
    Sleep    2s
    Click Element  id=remove-sauce-labs-bike-light
    Verify Cart Contents     2
    Page Should Not Contain   Sauce Labs Bike Light
    Sleep    2s
    Close Browser

Check the price
    Login To Sauce Demo
    Click Element  id:add-to-cart-sauce-labs-backpack
    Click Element  class=shopping_cart_link
    ${cart_price}=    Get Text   class=inventory_item_price
    Log To Console    Cart Price: ${cart_price}
    Click Element  id=continue-shopping
    ${home_price}=    Get Text   xpath=//div[@class='inventory_item'][1]//div[@class='inventory_item_price']
    Log To Console    Home Page Price: ${home_price}
    Should Be Equal   ${cart_price}   ${home_price}
    Sleep    2s
    Close Browser
    
