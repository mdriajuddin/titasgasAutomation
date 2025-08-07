*** Settings ***
Library           SeleniumLibrary
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}            https://stagenonmetered.titasgas.gov.bd/login
${BROWSER}        chrome

${month}            03
#22 to 31
${PendingOnlinePaymentBatchChecking01to21}    https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/checking?bank=&start_date=01%2F${month}%2F2025&end_date=21%2F${month}%2F2025&_csrf=dd14b7a1-03c3-47f1-b6ed-c6fb2fb46a91
${PendingOnlinePaymentBatchChecking22to30}    https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/checking?bank=&start_date=22%2F${month}%2F2025&end_date=31%2F${month}%2F2025&_csrf=dd14b7a1-03c3-47f1-b6ed-c6fb2fb46a91
${PendingOnlinePaymentBatchChecking}    https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/checking



#22 to 31
${PendingOnlinePaymentBatchPosting01to21}     https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/posting?bank=&start_date=01%2F${month}%2F2025&end_date=21%2F${month}%2F2025&_csrf=dd14b7a1-03c3-47f1-b6ed-c6fb2fb46a91
${PendingOnlinePaymentBatchPosting22to30}     https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/posting?bank=&start_date=22%2F${month}%2F2025&end_date=31%2F${month}%2F2025&_csrf=dd14b7a1-03c3-47f1-b6ed-c6fb2fb46a91
${PendingOnlinePaymentBatchPosting}     https://stagenonmetered.titasgas.gov.bd/payment-batch/through-api/pending-list/posting



*** Test Cases ***
Complete Manual Login Flow
    Wait For Credentials And Click Login
    Wait For OTP Page To Load
    Wait For OTP And Click Verify
    Wait For Welcome Heading


Review And Accept Pending BatchChecking01to21
    [Tags]    batch
    Run Keyword And Continue On Failure    Review And Accept Pending BatchChecking01to21

Review And Accept Pending BatchChecking22to30
    [Tags]    batch
    Run Keyword And Continue On Failure    Review And Accept Pending BatchChecking22to30

Review And Accept Pending BatchChecking
    [Tags]    batch
    Run Keyword And Continue On Failure    Review And Accept Pending BatchChecking


Review And Accept Pending BatchPosting01to21
    [Tags]  batch
    Run Keyword And Continue On Failure     Review And Accept Pending BatchPosting01to21

Review And Accept Pending BatchPosting22to30
    [Tags]  batch
    Run Keyword And Continue On Failure     Review And Accept Pending BatchPosting22to30

Review And Accept Pending BatchPosting
    [Tags]  batch
    Run Keyword And Continue On Failure     Review And Accept Pending BatchPosting



*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Auto Login With Env Vars
    ${username}=    Get Environment Variable    TITAS_USERNAME
    ${password}=    Get Environment Variable    TITAS_PASSWORD
    Input Text    name=username    ${username}
    Input Text    name=password    ${password}
    Click Button  xpath=//button[@type='submit' and normalize-space(.)='Login']

Wait For Credentials And Click Login
    Wait Until Keyword Succeeds    5 min    5 s    Credentials Should Be Filled
    Click Button    xpath=//button[@type='submit' and normalize-space(.)='Login']

Credentials Should Be Filled
    ${user}=    Get Value    name=username
    ${pass}=    Get Value    name=password
    Should Not Be Empty    ${user}
    Should Not Be Empty    ${pass}

Wait For OTP Page To Load
    Wait Until Element Is Visible    id=code    30 s

Wait For OTP And Click Verify
    Wait Until Keyword Succeeds    5 min    5 s    OTP Should Be Filled
    Click Button    xpath=//button[@type='submit' and (text()='Verify' or text()='Submit' or text()='SUBMIT')]

OTP Should Be Filled
    ${otp}=    Get Value    id=code
    Length Should Be    ${otp}    4

Wait For Welcome Heading
    Wait Until Element Is Visible    xpath=//h1[contains(., 'Welcome to Titas Gas Domestic Billing System')]    30 s
    Log To Console    ✅ Login success: Welcome heading found.




Review And Accept Pending BatchChecking01to21
    GO TO   ${PendingOnlinePaymentBatchChecking01to21}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    wait Until Element Is Visible    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    10 s
    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action
#    Sleep    1s
    Go To    ${PendingOnlinePaymentBatchChecking01to21}
    END

Review And Accept Pending BatchChecking22to30
    GO TO   ${PendingOnlinePaymentBatchChecking22to30}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    wait Until Element Is Visible    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    10 s
    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action
#    Sleep    1s
    Go To    ${PendingOnlinePaymentBatchChecking22to30}
    END

Review And Accept Pending BatchChecking
    GO TO   ${PendingOnlinePaymentBatchChecking}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action

#    Sleep    1s

    GGO TO   ${PendingOnlinePaymentBatchChecking}
    END




Review And Accept Pending BatchPosting01to21
    GO TO   ${PendingOnlinePaymentBatchPosting01to21}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action
#    Sleep    1s
    GO TO   ${PendingOnlinePaymentBatchPosting01to21}
    END






Review And Accept Pending BatchPosting22to30
    GO TO   ${PendingOnlinePaymentBatchPosting22to30}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    wait Until Element Is Visible    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    10 s
    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action

#    Sleep    1s

    Go To    ${PendingOnlinePaymentBatchPosting22to30}
    END

Review And Accept Pending BatchPosting
    GO TO   ${PendingOnlinePaymentBatchPosting}
    FOR    ${INDEX}    IN RANGE    1    10000
    Wait Until Page Contains Element    xpath=//table[@id="approval-list-table"]/tbody/tr    10 s
    ${row_count}=    Get Element Count    xpath=//table[@id="approval-list-table"]/tbody/tr
    Run Keyword Unless    ${row_count} > 0    Exit For Loop

    ${review_link}=    Get Element Attribute    xpath=//table[@id="approval-list-table"]/tbody/tr[1]/td[5]/a    href
    Go To    ${review_link}

    wait Until Element Is Visible    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]    10 s
    Click Element    xpath=//a[@href="#approval-review-modal" and contains(., 'Approval Action')]

    Wait Until Element Is Visible    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']    10 s
    Click Element    xpath=//a[contains(@class, 'btn') and contains(@class, 'green') and text()='Accept']

    ${alert}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alert}    Confirm Action
#    Sleep    1s
    GO TO   ${PendingOnlinePaymentBatchPosting}
    END
















#################### auto‑filling credentials from environment variables ####################

#Define environment variables in your system or terminal:
#bash
#export TITAS_USERNAME=myuser
#export TITAS_PASSWORD=mypassword
#
#cmd
#set TITAS_USERNAME=myuser
#set TITAS_PASSWORD=mypassword
#echo %TITAS_USERNAME%
#echo %TITAS_PASSWORD%


