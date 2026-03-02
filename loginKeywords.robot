*** Settings ***
Library           Selenium2Library

*** Keywords ***
Login To Sauce Demo
    Open Browser   https://www.saucedemo.com/   firefox
    Input Text     id:user-name   standard_user
    Input Text     id:password    secret_sauce
    Click Button   id:login-button