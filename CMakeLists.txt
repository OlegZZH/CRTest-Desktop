
cmake_minimum_required(VERSION 3.21.1)

option(LINK_INSIGHT "Link Qt Insight Tracker library" OFF)
option(BUILD_QDS_COMPONENTS "Build design studio components" OFF)

project(BenchmarkApp LANGUAGES CXX)
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}" "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(QT_QML_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml)
set(QML_IMPORT_PATH ${QT_QML_OUTPUT_DIRECTORY}
    CACHE STRING "Import paths for Qt Creator's code model"
    FORCE
)

find_package(Qt6  REQUIRED COMPONENTS Core Gui Widgets Qml Quick Concurrent)
qt_standard_project_setup()
qt_policy(SET QTP0001 NEW)
qt_policy(SET QTP0004 NEW)

qt_add_executable(${CMAKE_PROJECT_NAME} App/main.cpp
        App/model/model.h
        App/model/model.cpp
        App/model/cpuModel.h
        App/model/cpuModel.cpp
        App/model/gpuModel.h
        App/model/gpuModel.cpp
        App/model/ramModel.h
        App/model/ramModel.cpp
        App/model/diskModel.h
        App/model/diskModel.cpp
        App/controller/asyncDecorator.h
        App/controller/controller.h
        App/controller/controller.cpp
        App/controller/taskResult.h
        App/controller/taskResult.cpp
        App/controller/tests/basetest.h
        App/controller/tests/cputest.h
        App/controller/tests/cputest.cpp
        App/controller/tests/gpuTest.h
        App/controller/tests/RAMTest.h
        App/controller/tests/DISKTest.h
        App/macros.h
        App/logger.h)
qt_add_resources(${CMAKE_PROJECT_NAME} "configuration"
    PREFIX "/"
    FILES
        qtquickcontrols2.conf)

set_property(TARGET BenchmarkApp APPEND PROPERTY
        QT_ANDROID_PACKAGE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/android
)

target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE
        Qt6::Gui
        Qt6::Widgets
        Qt6::Qml)
include(qds)

if (BUILD_QDS_COMPONENTS)
    include(qmlcomponents OPTIONAL)
endif()

if (LINK_INSIGHT)
    include(insight OPTIONAL)
endif ()

include(GNUInstallDirs)
install(TARGETS ${CMAKE_PROJECT_NAME}
  BUNDLE DESTINATION .
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
