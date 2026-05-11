add_executable(drawers)

ecm_add_qml_module(drawers
    URI org.kde.tutorial
)

target_sources(drawers PRIVATE
    main.cpp
)

ecm_target_qml_sources(drawers SOURCES
    Main.qml
)

target_link_libraries(drawers PRIVATE
    Qt6::Quick
    Qt6::Qml
    Qt6::Gui
    Qt6::QuickControls2
    Qt6::Widgets
    KF6::I18n
    KF6::I18nQml
    KF6::CoreAddons
    KF6::IconThemes
)

install(TARGETS drawers ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
