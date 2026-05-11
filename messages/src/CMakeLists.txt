add_executable(messages)

ecm_add_qml_module(messages
    URI org.kde.tutorial
)

target_sources(messages PRIVATE
    main.cpp
)

ecm_target_qml_sources(messages SOURCES
    Main.qml
)

target_link_libraries(messages PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS messages ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
