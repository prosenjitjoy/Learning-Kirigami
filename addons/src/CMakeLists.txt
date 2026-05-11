add_executable(addons)

ecm_add_qml_module(addons
    URI org.kde.tutorial
)

target_sources(addons PRIVATE
    main.cpp
)

ecm_target_qml_sources(addons SOURCES
    Main.qml
    MyAboutPage.qml
    SettingsPage.qml
)

target_link_libraries(addons PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::I18n
    KF6::I18nQml
    KF6::CoreAddons
    KF6::IconThemes
)

install(TARGETS addons ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
