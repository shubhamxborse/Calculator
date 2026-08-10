cmake_minimum_required(VERSION 3.16)

project(Calculator VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appCalculator
    main.cpp
    calculator.cpp
)

qt_add_qml_module(appCalculator
    URI Calculator
    VERSION 1.0

    QML_FILES
        Main.qml
        NumberButton.qml
        OperationButton.qml

    SOURCES
        calculator.h
        calculator.cpp
)

set_target_properties(appCalculator PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appCalculator
    PRIVATE Qt6::Quick
)