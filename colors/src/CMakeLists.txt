add_executable(colors)

ecm_add_qml_module(colors
    URI org.kde.tutorial
    GENERATE_PLUGIN_SOURCE
)

target_sources(colors PRIVATE
    main.cpp
)

ecm_target_qml_sources(colors
    SOURCES Main.qml
)

target_link_libraries(colors PRIVATE
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    KF6::Kirigami
    KF6::CoreAddons
    KF6::I18n
    KF6::I18nQml
    KF6::IconThemes
)

install(TARGETS colors ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})

