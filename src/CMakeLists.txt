qt_add_executable(sanar-ejen main.cpp)

target_compile_definitions(sanar-ejen PRIVATE
    PROJECT_VERSION="${PROJECT_VERSION}"
)

qt_add_qml_module(sanar-ejen
    URI Sanar.Ejen
    VERSION 1.0
    QML_FILES
        qml/Main.qml
)

target_link_libraries(sanar-ejen PRIVATE Qt6::Core Qt6::Gui Qt6::Quick)

install(TARGETS sanar-ejen RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
