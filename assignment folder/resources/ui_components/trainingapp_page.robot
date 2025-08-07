*** Settings ***
Library    Browser
Resource    ../config/config.robot
Resource    ../config/secret.robot
Resource    ../config/course_data.robot
Library    String

*** Variables ***
${LOGIN_INPUT_USERNAME}    id=input-username
${LOGIN_INPUT_PASSWORD}    id=input-password
${LOGIN_BUTTON}    id=button-login

${OVERVIEW_NAVBAR}    id=navBar
${OVERVIEW_CREATE_BUTTON}    id=create-course-button
${OVERVIEW_ENROLL_BUTTON}    id=enroll-course-button
${OVERVIEW_ENROLLED_BUTTON}    id=enrolled-course-button

${CREATE_COURSE_NAME}    id=input-course-name
${CREATE_COURSE_DESCRIPTION}    id=textarea-description
${CREATE_COURSE_LOCATION}    id=select-location
${CREATE_COURSE_DATE}    id=input-date
${CREATE_COURSE_START}    id=input-time-start
${CREATE_COURSE_END}    id=input-time-end
${CREATE_COURSE_LECTUROR}    id=input-teacher
${CREATE_COURSE_PHONE}    id=input-contact-phone
${CREATE_COURSE_EMAIL}    id=input-contact-email
${CREATE_COURSE_BUTTON}    id=button-add-course

${SUMMARY}    id=button-approve

*** Keywords ***
Enter Username
    [Arguments]    ${username}=${USER.username}
    Fill Text    selector=${LOGIN_INPUT_USERNAME}    txt=${username}

Enter Password
    [Arguments]    ${password}=${USER.password}
    Fill Text    selector=${LOGIN_INPUT_PASSWORD}    txt=${password}

Login
    [Arguments]    ${username}=${USER.username}    ${password}=${USER.password}
    Enter Username    username=${username}
    Enter Password    password=${password}
    Click    ${LOGIN_BUTTON}

Select Course Type
    [Arguments]    ${type}=Workshop
    Click    id=radio-course-${type}

Create Course
    [Arguments]    
    ...    ${name}=${COURSE_ROBOTFRAMEWORK.name}    
    ...    ${description}=${COURSE_ROBOTFRAMEWORK.description} 
    ...    ${type}=${COURSE_ROBOTFRAMEWORK.type}
    ...    ${location}=${COURSE_ROBOTFRAMEWORK.location}
    ...    ${date}=${COURSE_ROBOTFRAMEWORK.date}
    ...    ${start}=${COURSE_ROBOTFRAMEWORK.start}
    ...    ${end}=${COURSE_ROBOTFRAMEWORK.end}
    ...    ${teacher}=${COURSE_ROBOTFRAMEWORK.teacher}
    ...    ${phone}=${COURSE_ROBOTFRAMEWORK.phone}
    ...    ${email}=${COURSE_ROBOTFRAMEWORK.email}
    Click    ${OVERVIEW_CREATE_BUTTON}
    Fill Text    selector=${CREATE_COURSE_NAME}    txt=${name}
    Fill Text    selector=${CREATE_COURSE_DESCRIPTION}    txt=${description}
    Select Course Type    ${type}
    Select Options By    ${CREATE_COURSE_LOCATION}    value    ${location}
    Fill Text   selector=${CREATE_COURSE_DATE}    txt=${date}
    Fill Text   selector=${CREATE_COURSE_START}    txt=${start}
    Fill Text   selector=${CREATE_COURSE_END}    txt=${end}
    Fill Text    selector=${CREATE_COURSE_LECTUROR}    txt=${teacher}
    Fill Text    selector=${CREATE_COURSE_PHONE}    txt=${phone}
    Fill Text    selector=${CREATE_COURSE_EMAIL}    txt=${email}
    Click    ${CREATE_COURSE_BUTTON}