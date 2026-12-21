
cmake_minimum_required(VERSION 3.25)

project(omnilexicon
    VERSION 0.1.0
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(Qt6 REQUIRED COMPONENTS
    Quick
    QuickControls2
    Sql
)

qt_standard_project_setup()

qt_policy(SET QTP0001 NEW)

# ----------------------------------
# C++ SOURCES
# ----------------------------------

file(GLOB_RECURSE SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/src/*.cc"
)

file(GLOB_RECURSE HEADERS CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/include/*.hh"
)

# ----------------------------------
# QML VIEWS
# ----------------------------------

file(GLOB_RECURSE QML_FILES CONFIGURE_DEPENDS
    RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
    "${CMAKE_CURRENT_SOURCE_DIR}/src/view/*.qml"
)

# ----------------------------------
# EXECUTABLE
# ----------------------------------

qt_add_executable(omnilexicon_app
    ${SOURCES}
    ${HEADERS}
)

set_target_properties(omnilexicon_app PROPERTIES
    OUTPUT_NAME omnilexicon
)

# ----------------------------------
# QML MODULE
# ----------------------------------

qt_add_qml_module(omnilexicon_app
    URI Omnilexicon
    VERSION 1.0

    QML_FILES
        ${QML_FILES}
)

# ----------------------------------
# INCLUDE DIRECTORIES
# ----------------------------------

target_include_directories(omnilexicon_app PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
)

# ----------------------------------
# QT LIBRARIES
# ----------------------------------

target_link_libraries(omnilexicon_app PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Sql
)

# ----------------------------------
# COMPILER OPTIONS
# ----------------------------------

target_compile_options(omnilexicon_app PRIVATE
    $<$<CONFIG:Debug>:-g>
    $<$<CONFIG:Debug>:-O0>
    $<$<CONFIG:Debug>:-Wall>
    $<$<CONFIG:Debug>:-Wextra>

    $<$<CONFIG:Release>:-O2>
    $<$<CONFIG:Release>:-DNDEBUG>
)
