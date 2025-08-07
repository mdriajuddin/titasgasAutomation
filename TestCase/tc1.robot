#*** settings ***
#
#Library SeleniumLibrary
#*** Variables ***
#
#*** Test Cases ***
#LoginTest
#
#    open browser     https://demo.nopcommerce.com/  chrome
#
#*** keywords ***

*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}     https://stagenonmetered.titasgas.gov.bd/login
${BROWSER}    chrome

*** Test Cases ***
Open Example Website
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Auto Login With Env Vars
    Sleep    5s
    Close Browser
