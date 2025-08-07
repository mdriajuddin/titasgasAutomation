*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}          https://stagenonmetered.titasgas.gov.bd/login    # ← change if your address differs
${BROWSER}      chrome                                      # or firefox / edge …

*** Test Cases ***
Login After Manual Credential Entry
    Wait For User To Enter Credentials
    Click Button    xpath=//button[@type='submit' and normalize-space(.)='Login']
    # Optionally verify successful login here, e.g.:
    # Wait Until Page Contains Element    css:div.dashboard

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Wait For User To Enter Credentials
    Comment    Poll every 5 s (up to 5 min) until BOTH fields are non‑empty
    Wait Until Keyword Succeeds    5 min    5 s    Credentials Should Be Filled

Credentials Should Be Filled
    ${user}=    Get Value    name=username
    ${pass}=    Get Value    name=password
    Should Not Be Empty    ${user}
    Should Not Be Empty    ${pass}
