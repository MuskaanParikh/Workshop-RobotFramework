*** Settings ***
Resource    ../../resources/config/config.robot
Resource    ../../resources/ui_components/trainingapp_page.robot
Resource    ../../resources/utils/verificator.robot
Test Setup    Open TrainingApp in New Browser Window    1

*** Test Cases ***
TEST LOGIN
    Login

TEST CREATE COURSE
    Login
    Create Course