qt_add_executable(sanar-ejen main.cpp)

target_compile_definitions(sanar-ejen PRIVATE
    PROJECT_VERSION="${PROJECT_VERSION}"
    LOCALEDIR="${SANAR_EJEN_LOCALEDIR}"
)

qt_add_qml_module(sanar-ejen
    URI Sanar.Ejen
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/AuthCard.qml
        qml/DetailsSection.qml
        qml/DialogButton.qml
        qml/IdentitySelector.qml
        qml/PasswordField.qml
    SOURCES
        i18n/Translator.h
        i18n/Translator.cpp
        agent/AuthAgent.h
        agent/AuthAgent.cpp
)

target_include_directories(sanar-ejen PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/i18n ${CMAKE_CURRENT_SOURCE_DIR}/agent)

target_link_libraries(sanar-ejen PRIVATE Qt6::Core Qt6::Gui Qt6::Quick SanarStyle::sanar-style PolkitQt6-1::Agent)

install(TARGETS sanar-ejen RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES
    ${PROJECT_SOURCE_DIR}/resources/icons/org.nuros.sanar.ejen.svg
    ${PROJECT_SOURCE_DIR}/resources/icons/org.nuros.sanar.ejen-symbolic.svg
    DESTINATION ${CMAKE_INSTALL_DATADIR}/icons/hicolor/scalable/apps)
install(FILES ${PROJECT_SOURCE_DIR}/resources/desktop/org.nuros.sanar.ejen.desktop
    DESTINATION ${CMAKE_INSTALL_DATADIR}/applications)
install(FILES ${PROJECT_SOURCE_DIR}/resources/desktop/org.nuros.sanar.ejen.desktop
    DESTINATION ${CMAKE_INSTALL_FULL_SYSCONFDIR}/xdg/autostart)
install(FILES ${PROJECT_SOURCE_DIR}/resources/desktop/org.nuros.sanar.ejen.metainfo.xml
    DESTINATION ${CMAKE_INSTALL_DATADIR}/metainfo)
